= Arsitektur Backend

Bab ini dikerjakan oleh *Backend Architect* (Taruna Isra, Anggota 1 & 4)[cite: 23].

== Struktur Database (Firestore)

Sistem E-Kantin menggunakan *Google Firestore* sebagai basis data utama. 
Arsitektur yang dipakai adalah *document-based NoSQL*, di mana setiap data 
tersimpan dalam *collections* dan *documents*.

Terdapat *tiga collection utama* yang digunakan dalam aplikasi[cite: 13, 15, 17]:

1. *Users*
   - Menyimpan informasi akun pengguna.
   - Struktur field:
     - `uid: string`
     - `email: string`
     - `displayName: string`
     - `createdAt: timestamp`

2. *Products*
   - Menyimpan data produk kantin.
   - Struktur field:
     - `id: string`
     - `name: string`
     - `price: number`
     - `stock: number`
     - `imageUrl: string`

3. *Transactions*
   - Menyimpan riwayat pemesanan.
   - Struktur field:
     - `userId: string`
     - `items: list`
     - `totalPrice: number`
     - `pickupTime: string`
     - `createdAt: timestamp`

---

=== Tampilan Database Firebase

// Masukkan screenshot Firebase console
#figure(
  image("../images/WhatsApp Image 2025-12-06 at 13.58.56.jpeg", width: 80%),
  caption: [watermark_firebase_database]
)
*Gambar menunjukkan struktur collection `Users`, `Products`, dan `Transactions`.*

---

== Data Seeding

Sesuai instruksi ujian, Backend Architect wajib melakukan *seeding minimal 10 produk* ke Firestore[cite: 27].

Proses ini dilakukan menggunakan class `SeedService()`.

Berikut snippet kode yang digunakan:

```dart
class SeedService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> seedProducts() async {
    List<ProductModel_taruna> items = [
      ProductModel_taruna(productId: "1", name: "Nasi Goreng", price: 15000, stock: 20, imageUrl: "https://via.placeholder.com/300?text=Nasi+Goreng"),
      ProductModel_taruna(productId: "2", name: "Ayam Geprek", price: 14000, stock: 15, imageUrl: "https://via.placeholder.com/300?text=Ayam+Geprek"),
      ProductModel_taruna(productId: "3", name: "Soto Ayam", price: 12000, stock: 25, imageUrl: "https://via.placeholder.com/300?text=Soto+Ayam"),
      ProductModel_taruna(productId: "4", name: "Gado-gado", price: 11000, stock: 18, imageUrl: "https://via.placeholder.com/300?text=Gado+Gado"),
      ProductModel_taruna(productId: "5", name: "Lumpia Goreng", price: 10000, stock: 30, imageUrl: "https://via.placeholder.com/300?text=Lumpia"),
      ProductModel_taruna(productId: "6", name: "Rendang Daging", price: 18000, stock: 12, imageUrl: "https://via.placeholder.com/300?text=Rendang"),
      ProductModel_taruna(productId: "7", name: "Bakso Kuah", price: 13000, stock: 22, imageUrl: "https://via.placeholder.com/300?text=Bakso"),
      ProductModel_taruna(productId: "8", name: "Mie Rebus", price: 9000, stock: 35, imageUrl: "https://via.placeholder.com/300?text=Mie+Rebus"),
      ProductModel_taruna(productId: "9", name: "Es Cendol", price: 8000, stock: 40, imageUrl: "https://via.placeholder.com/300?text=Es+Cendol"),
      ProductModel_taruna(productId: "10", name: "Tahu Goreng", price: 7000, stock: 28, imageUrl: "https://via.placeholder.com/300?text=Tahu+Goreng"),
      ProductModel_taruna(productId: "11", name: "Perkedel", price: 6000, stock: 32, imageUrl: "https://via.placeholder.com/300?text=Perkedel"),
      ProductModel_taruna(productId: "12", name: "Sup Iga", price: 16000, stock: 14, imageUrl: "https://via.placeholder.com/300?text=Sup+Iga"),
    ];

    for (var item in items) {
      await _db.collection("products").doc(item.productId).set(item.toJson());
    }
  }
}
```

=== Bukti Seeding Firebase

#figure(
  image("../images/WhatsApp Image 2025-12-07 at 10.34.10.jpeg", width: 80%),
  caption: [watermark_firebase_seeding]
)

Gambar menunjukkan total >10 produk berhasil masuk ke Firestore.
== Integrasi dengan Flutter

Backend menghubungkan Firestore dengan UI menggunakan async fetch sederhana:

```dart
Future<List<Product>> fetchProducts() async {
  final snapshot = await FirebaseFirestore.instance
      .collection('products')
      .get();

  return snapshot.docs
      .map((doc) => Product.fromJson(doc.data() as Map<String, dynamic>))
      .toList();
}
```

Backend juga menangani update stok saat checkout (Transaction write):
```dart
Future<void> decreaseStock(String productId, int qty) async {
  final ref = FirebaseFirestore.instance.collection('products').doc(productId);
  FirebaseFirestore.instance.runTransaction((transaction) async {
    final snapshot = await transaction.get(ref);
    final stock = snapshot['stock'];
    transaction.update(ref, {"stock": stock - qty});
  });
}
```

