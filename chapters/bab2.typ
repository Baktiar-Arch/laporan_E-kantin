
= Bukti Keaslian Kode (Strict Mode)

Bab ini mendokumentasikan bukti keaslian kode (code authenticity) sesuai instruksi ujian. 
Dokumen menampilkan watermark inisial pada nama class/func/widget, cuplikan kode utama per anggota, 
serta *logic trap* (diskon ganjil/genap NIM) yang menjadi signature algoritmis kelompok.

== Ringkasan Watermark Inisial
Setiap anggota wajib menambahkan suffix inisial pada nama class, fungsi, dan widget untuk menandai kepemilikan kode.

#table(
  columns: (1fr, 1fr, 2fr, 1.5fr),
  [*Anggota*], [*NIM*], [*Peran*], [*Suffix (watermark)*],
  [Taruna Isra], [362458302073], [Backend Architect & Transaction Logic], [`_Taruna`],
  [Yogi Maulana], [362458302116], [UI Engineer], [`_Yogi`],
  [Ahmad Bachtiar Raflyansyah (Rapli)], [362458302141], [Auth & Navigation / QA Lead], [`_Rapli`],
)

#figure(
  image("../images/watermark_login.png", width: 80%),
  caption: [watermark_login]
)
#figure(
  image("../images/watermark_register.png", width: 80%),
  caption: [watermark_register]
)
#figure(
  image("../images/watermark_backend.png", width: 80%),
  caption: [watermark_backend]
)

#figure(
  image("../images/auth_service.png", width: 80%),
  caption: [watermark_auth_service]
)

== Bukti Kode — Anggota 1 (Backend Architect — Taruna)

```dart
class ProductModel_Taruna {
  final String id;
  final String name;
  final int price;
  final int stock;

  ProductModel_Taruna({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
  });

  factory ProductModel_Taruna.fromJson(Map<String, dynamic> json, String id) {
    return ProductModel_Taruna(
      id: id,
      name: json['name'] as String,
      price: json['price'] as int,
      stock: json['stock'] as int,
    );
  }

  Map<String, dynamic> toJson_Taruna() => {
    'name': name,
    'price': price,
    'stock': stock,
  };
}
```

== Bukti Kode — Anggota 2 (UI Engineer — Yogi)

```dart
class LoginScreen_Yogi extends StatefulWidget {
  const LoginScreen_Yogi({super.key});

  @override
  State<LoginScreen_Yogi> createState() => _LoginScreenState_Yogi();
}
```

== Bukti Kode — Anggota 3 (Auth & Navigation — Rapli)

```dart
String? validatePassword_Rapli(String? value) {
  if (value == null || value.length < 6) {
    return 'Password minimal 6 karakter';
  }
  return null;
}
```

== Bukti Kode — Anggota 4 (Transaction Logic — Taruna)

```dart
double hitungDiskon_Taruna(String nim, double total) {
  int lastDigit = int.parse(nim.trim().characters.last);
  return (lastDigit % 2 != 0) ? total * 0.95 : total;
}
```

== Bukti Kode — Anggota 5 (QA Lead & Integration — Rapli)

```dart
class LoadingIndicator_Rapli extends StatelessWidget {
  const LoadingIndicator_Rapli({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}
```




