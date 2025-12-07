
= Implementasi Antarmuka & Autentikasi
Dikerjakan oleh *UI Engineer (Yogi)* dan *Auth & Navigation Controller (Rapli)* [cite: 28, 33].

Bab ini menjelaskan implementasi halaman Login, Register, Navigasi, Validator, serta layanan autentikasi Firebase. Seluruh kode menggunakan watermark sesuai instruksi ujian, yaitu suffix nama anggota pada setiap variabel, class, dan fungsi.

== Arsitektur Fitur Autentikasi
Fitur autentikasi dibangun dari beberapa komponen utama:

- `LoginScreen_Yogi` → UI halaman login    
- `RegisterScreen_Yogi` → UI halaman register    
- `AuthService_Rapli` → Logika autentikasi Firebase    
- Validator Rapli → Validasi email & password    
- `LoadingIndicator_Rapli` → Komponen loading (Anggota 5)    
- `Navigator.pushReplacement` → Routing sesuai tugas anggota 3    

Struktur ini mengikuti pembagian tugas UAS:
- *Anggota 3* → Logika Autentikasi & Navigasi    
- *Anggota 5* → QA Testing & Loading Widget    

== Implementasi Halaman Login
Berikut contoh implementasi login dengan watermark variabel Yogi dan validator Rapli:

```dart
class LoginScreen_Yogi extends StatefulWidget {
  const LoginScreen_Yogi({super.key});

  @override
  State<LoginScreen_Yogi> createState() => _LoginScreen_YogiState();
}
```

Contoh penggunaan validator pada TextFormField:

`dart
validator: _authService_Rapli.validateEmail_Rapli;
```
`dart
validator: _authService_Rapli.validatePassword_Rapli;
```

Pemanggilan autentikasi:

```dart
await _authService_Rapli.loginUser_Rapli(
  email: _email_Yogi.text.trim(),
  password: _password_Yogi.text.trim(),
);
```

Navigasi setelah login sukses:

```dart
Navigator.pushReplacementNamed(context, '/home');
```

== Implementasi Halaman Register
Setelah register sukses, diarahkan kembali ke halaman login (sesuai tugas anggota 3):

```dart
Navigator.pushReplacementNamed(context, '/login');
```

== Validator oleh Rapli
Instruksi UAS mengharuskan:

- Email harus sesuai domain kampus
- Password minimal 6 karakter
- Seluruh fungsi memiliki watermark

Contoh implementasi validator password:

```dart
String? validatePassword_Rapli(String? value) {
  // Cek jika nilainya null atau jika panjangnya kurang dari 6
  if (value == null || value.length < 6) { 
    return 'Password harus minimal 6 karakter';
  }
  // Jika panjangnya 6 karakter atau lebih, kembalikan null (valid)
  return null;
}
```

== Layanan AuthService_Rapli
Implementasi login pada Firebase Auth:

```dart
Future<User?> loginUser_Rapli({required String email, required String password}) async {
  return await _auth_Rap
      .signInWithEmailAndPassword(email: email, password: password)
      .then((cred) => cred.user);
}
```

Penyimpanan user baru ke Firestore:

```dart
   if (userR != null) {
        // 2. Simpan Data ke Firestore (Collection: Users)
        await _firestore_Rap.collection('Users').doc(nim).set({
          'user_id': nim,
          'email': email,
          'full name': fullName,
          'password': password, // Disimpan sesuai Data Dictionary
        });
      }
      return userR;
    } catch (e) {
      print("Error Register: $e");
      return null;
    }
  }
```

== Navigasi Antar Halaman
Alur autentikasi berjalan sebagai berikut:

#block[
  *Alur Autentikasi:*
  
  1. Start
  2. User isi Email & Password
  3. Validator cek input
  4. Firebase Auth proses
  5. Sukses? 
     - Ya → Pindah halaman (pushReplacement) → End
     - Tidak → Tampilkan pesan error → kembali ke langkah 2
]

== Bukti Watermark (Keaslian Kode)
Semua kode memiliki penamaan unik sesuai instruksi:

#figure(
  image("../images/controller_ui.png", width: 80%),
  caption: [Controller UI: _email_Yogi, _password_Yogi]
)
#figure(
  image("../images/auth_service.png", width: 80%),
  caption: [Auth service: AuthService_Rapli]
)
#figure(
  image("../images/loading_indicator.png", width: 80%),
  caption: [Loading widget: LoadingIndicator_Rapli]
)

#figure(
  image("../images/validator_passwd.png", width: 80%),
  caption: [Validator: validatePassword_Rapli]
)


///- Controller UI: _email_Yogi, _password_Yogi
///- Auth service: AuthService_Rapli
///- Loading widget: LoadingIndicator_Rapli
///- Validator: validatePassword_Rapli

// Tambahkan screenshot bukti
// #image("../images/watermark_code.png", width: 80%)
