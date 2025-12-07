= Pendahuluan

Aplikasi Smart E-Kantin merupakan sebuah aplikasi mobile yang dikembangkan menggunakan Flutter dengan dukungan backend Firebase. Aplikasi ini dirancang untuk mempermudah proses pemesanan makanan di lingkungan poliwangi agar lebih cepat, terstruktur, dan mengurangi antrean manual. Sistem ini menyediakan fitur utama seperti autentikasi pengguna, daftar produk, keranjang belanja, perhitungan total pesanan, hingga proses checkout.

Pengembangan aplikasi dilakukan secara kolaboratif dengan pembagian tugas yang jelas antar anggota tim sesuai instruksi dosen. Setiap anggota bertanggung jawab pada aspek berbeda seperti backend, UI, autentikasi, state management, serta QA & dokumentasi.

== Deskripsi Aplikasi

Aplikasi Smart E-Kantin memisahkan arsitektur menjadi beberapa bagian utama:

- *UI Layer*: Berisi tampilan antarmuka seperti Login, Register, Home, dan Cart.
- *Auth Layer*: Mengelola login, registrasi, dan validasi melalui Firebase Auth.
- *State Management*: Mengatur state keranjang, perhitungan total, diskon berbasis NIM ganjil/genap.
- *Backend Service*: Mengelola Firestore untuk data produk dan transaksi.
- *QA & Testing*: Memastikan aplikasi berjalan stabil, bebas error, dan terintegrasi dengan baik antar modul.

== Pembagian Tanggung Jawab Tim

Di bawah ini adalah tabel resmi pembagian tugas berdasarkan instruksi UAS:

- *Anggota*: Ahmad Bachtiar Rafliansyah  
  *NIM*: 362458302141  
  *Tugas*: Auth & Navigation Controller; QA Lead  

- *Anggota*: Yogi Maulana  
  *NIM*: 362458302116  
  *Tugas*: UI Engineer  

- *Anggota*: Taruna Isra  
  *NIM*: 362458302073  
  *Tugas*: Backend Architect & Transaction Logic  

== Ringkasan Tugas Per Anggota

*Anggota 1 – Backend Architect*  
- Setup Firebase (Auth & Firestore).  
- Membuat model data (user & product).  
- Melakukan seeding minimal 10 produk.

*Anggota 2 – UI Engineer*  
- Membuat tampilan Login, Register, Home, Cart.  
- Mengerjakan slicing UI dengan Stateless/StatefulWidget.  
- Mengelola assets, icon, font.

*Anggota 3 – Auth & Navigation (Rafli)*  
- Implementasi login & register menggunakan Firebase Auth.  
- Routing menggunakan `Navigator.pushReplacement`.  
- Validasi form (email valid, password ≥ 6 karakter).

*Anggota 4 – Transaction Logic*  
- State management keranjang (Provider/GetX/Bloc).  
- Logika tambah & hapus item cart.  
- Logika diskon berdasarkan ganjil/genap NIM.  
- Update stok di Firestore.

*Anggota 5 – QA Lead & Integration (Rafli)*  
- Menggabungkan seluruh branch (merge & conflict resolution).  
- Testing: memastikan ListView.builder tidak error pada data kosong.  
- Membuat widget `LoadingIndicator`.  
- Menyusun dokumentasi laporan & video demo.



// Tabel diperbaiki: setiap baris sekarang memiliki tiga kolom (Anggota, NIM, Tugas)