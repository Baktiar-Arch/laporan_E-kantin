= State Management & Logic

Dikerjakan oleh Transaction Logic Specialist[cite: 37].

== Pendahuluan

Bab ini menjelaskan implementasi pengelolaan state keranjang (cart) serta logika transaksi dan checkout pada aplikasi E‑Kantin. Implementasi menggunakan pola *Provider* untuk state management dan memanfaatkan fitur Transaction pada Firebase Firestore untuk memastikan atomicity saat mengurangi stok dan menyimpan data transaksi.[cite: 37, 41]

== State Keranjang

State keranjang diimplementasikan melalui sebuah provider (`CartProvider_taruna`) yang bertanggung jawab menyimpan daftar item, menyediakan operasi add/remove/clear, dan menghitung total harga. Provider mengikuti pola `ChangeNotifier` sehingga perubahan state otomatis memicu rebuild UI melalui `Consumer` atau `Provider.of` pada layer tampilan.[cite: 38]

---

=== Struktur State dan Model

Model produk minimal memiliki atribut berikut:

- `productId`
- `name`
- `price`
- `imageUrl`

Provider menyimpan daftar `_cartItems : List<ProductModel_taruna>` dan mengekspos getter `cartItems` serta `totalPrice`.

=== Operasi pada Cart

Operasi penting pada provider:

- `addToCart(product)` — menambahkan satu instance produk ke daftar.
- `removeFromCart(productId)` — menghapus satu instance (decrement quantity) dengan mencari index item pertama yang cocok.
- `clearCart()` — mengosongkan keranjang.

Contoh snippet (ringkasan):

```dart
void addToCart(ProductModel_taruna product) {
  _cartItems.add(product);
  notifyListeners();
}

void removeFromCart(String productId) {
  final index = _cartItems.indexWhere((item) => item.productId == productId);
  if (index != -1) {
    _cartItems.removeAt(index);
    notifyListeners();
  }
}

double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);
```

=== Representasi Quantity di UI

Pada level UI (CartScreen), quantity dihitung melalui grouping in‑memory:

- Iterasi list `_cartItems`, lalu kumpulkan berdasarkan `productId` untuk menghasilkan `quantity` bagi setiap produk.
- Pendekatan ini sederhana dan cocok untuk aplikasi kecil; untuk skala besar disarankan menyimpan quantity secara eksplisit di model cart.

== Logika Diskon NIM

Aplikasi menerapkan aturan diskon sederhana berdasarkan digit terakhir NIM pengguna:

- Jika digit terakhir *ganjil* → diskon *5%* dari `totalPrice`.
- Jika digit terakhir *genap* → diskon *10%* (diinterpretasikan sebagai simulasi gratis ongkir).

Fungsi perhitungan diskon pada provider dirangkum sebagai berikut:

```dart
double getDiscount_taruna(String nim) {
  try {
    int lastDigit = int.parse(nim[nim.length - 1]);
    if (lastDigit % 2 == 1) {
      return totalPrice * 0.05; // Ganjil
    } else {
      return totalPrice * 0.10; // Genap
    }
  } catch (e) {
    return 0.0;
  }
}

double getFinalPrice_taruna(String nim) => totalPrice - getDiscount_taruna(nim);
```

=== Contoh Perhitungan

Jika `totalPrice = 20000`:

- NIM berakhiran `9` (ganjil): diskon = 1.000 → final = 19.000
- NIM berakhiran `8` (genap): diskon = 2.000 → final = 18.000

== Perhitungan Checkout & Transaction Write

Checkout menggabungkan perhitungan diskon dan operasi update stok + penyimpanan transaksi pada Firestore secara atomik. Implementasi memanfaatkan `FirebaseFirestore.runTransaction(...)` untuk memastikan kedua langkah (update stok dan simpan transaksi) berhasil secara keseluruhan atau dibatalkan jika ada kegagalan.

=== Alur Checkout

1. Generate `trxId` unik (menggunakan timestamp + random).
2. Group item di cart berdasarkan `productId` dan hitung quantity.
3. Hitung `finalPrice` menggunakan logika diskon berdasarkan NIM.
4. Jalankan Firestore transaction:
   - Untuk setiap produk: `transaction.update(productRef, {'stock': FieldValue.increment(-qty)})`.
   - `transaction.set(transactionRef, transactionModel.toJson())`.
5. Jika sukses: `clearCart()` dan kembalikan info transaksi ke UI.

=== Keunggulan Transaction

- Mencegah kondisi race ketika dua pengguna checkout bersamaan pada stok produk yang sama.
- Menjamin tidak ada transaksi tercatat tanpa pengurangan stok atau sebaliknya.

=== Contoh Output Transaksi

Struktur yang disimpan ke `transactions/{trxId}`:

- `trxId`
- `totalFinal`
- `status`
- `items` (array objek `{product_id, name, price, quantity}`)
- `userId` (NIM)
- `pickupTime`
- `createdAt`

== Integrasi UI — CartScreen

Pada level UI:

- `Consumer<CartProvider_taruna>` menampilkan daftar grouped items dan quantity.
- Tombol `+` memanggil `addToCart(product)` → bertambah 1 instance.
- Tombol `-` memanggil `removeFromCart(productId)` → mengurangi 1 instance.
- Tombol `delete` menghapus semua instance produk dengan perulangan remove sesuai quantity.
- Tombol `Checkout` akan menavigasi ke layar konfirmasi dan memicu `checkout_taruna(...)` pada provider.

== Pengujian

Skenario uji minimal:

1. *Diskon NIM*: uji dengan NIM ganjil/genap untuk memastikan rate diskon benar.
2. *Add/Remove*: pastikan quantity berubah sesuai aksi tombol + / − / delete.
3. *Atomicity*: dua device checkout bersamaan pada produk yang stoknya terbatas; pastikan stok akhir konsisten.
4. *Error handling*: kondisi parsing NIM error harus menghasilkan diskon 0 dan tidak menghentikan proses checkout.

== Kesimpulan

Implementasi Provider untuk state keranjang memberikan solusi sederhana dan reaktif untuk kebutuhan E‑Kantin. Logika diskon NIM mudah diikuti dan fleksibel untuk dikembangkan (misal: menambah aturan diskon lain). Penggunaan Firestore Transaction memastikan integritas data stok dan transaksi, mengurangi risiko inkonsistensi pada kondisi concurrency.

== Lampiran: Potongan Kode (Ringkasan)

```dart
// Contoh ringkasan checkout transaction
 Future<Map<String, dynamic>> checkout_taruna({
    required String nim,
    required String pickupTime,
  }) async {
    try {
      final trxId = 'TRX${DateTime.now().millisecondsSinceEpoch}${Random().nextInt(1000)}';
      final Map<String, Map<String, dynamic>> grouped = {};
      for (var item in _cartItems) {
        final key = item.productId;
        if (!grouped.containsKey(key)) {
          grouped[key] = {
            'product': item,
            'quantity': 1,
          };
        } else {
          grouped[key]!['quantity'] = grouped[key]!['quantity'] + 1;
        }
      }
```

