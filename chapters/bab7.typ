= Pengujian & Penutup

== Handling Data
Bukti fitur `ListView.builder` tidak error saat data kosong dan implementasi `LoadingIndicator`[cite: 44, 45].

```dart
// Contoh penggunaan ListView.builder
  child: ListView.builder(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + kToolbarHeight + 25,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            itemCount: products_Yogi.length,
            itemBuilder: (context, index) {
              final product = products_Yogi[index];
              final price =
                  'Rp ${product.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';

              return Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: Card(
                  color: Colors.white.withOpacity(0.12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: Colors.white.withOpacity(0.18)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(18),
```

```dart
// Contoh penggunaan LoadingIndicator
import 'package:flutter/material.dart';

/// Loading indicator widget - Anggota 5 (Rapli)
/// Watermark: suffix `_Rapli` applied to class and helpers
class LoadingIndicator_Rapli extends StatelessWidget {
  const LoadingIndicator_Rapli({super.key});

  /// Named route (optional) - register in `main.dart` to use `pushNamed`
  static const String routeName_Rapli = '/loading_rapli';

  /// Convenience route builder
  static Route<dynamic> route_Rapli() {
    return MaterialPageRoute<void>(builder: (_) => const LoadingIndicator_Rapli());
  }

  @override
  Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}
```

== Link Video Demo
Berikut adalah link video demo aplikasi yang diunggah ke Google Drive/YouTube:
- *Link:* [https://youtu.be/6z52cYUoWAw?si=FEa7qcGHn3OXig8t]