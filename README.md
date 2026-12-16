# AmeKey Store

Aplikasi toko gantungan kunci pintar berbasis QR Code yang dikembangkan menggunakan Flutter. AmeKey Store menyediakan produk gantungan kunci QR Code standar dan custom yang dapat digunakan untuk membantu menemukan pemilik barang ketika barang hilang.

## Identitas Pengembang

- **Nama:** Amelia Agustina
- **NIM:** 701240083
- **Kelas:** SI 5C
- **Program Studi:** Sistem Informasi
- **Universitas:** UIN Sulthan Thaha Saifuddin Jambi

## Deskripsi Aplikasi

AmeKey Store merupakan aplikasi penjualan gantungan kunci pintar yang dilengkapi QR Code personal. Pengguna dapat melihat katalog produk, memilih produk, memasukkan produk ke keranjang, melakukan pemesanan, dan mengunggah bukti pembayaran.

## Fitur Aplikasi

### Fitur Pembeli
- Registrasi dan login akun.
- Melihat dan mencari produk.
- Memilih produk standar dan custom.
- Melihat detail produk.
- Menambahkan produk ke keranjang.
- Melakukan checkout dan mengisi data penerima.
- Memilih lokasi pengiriman melalui peta.
- Melakukan pembayaran transfer manual.
- Mengunggah bukti pembayaran.
- Melihat riwayat pesanan.
- Membuat dan mengaktifkan QR Profil Saya.

### Fitur Admin
- Login admin.
- Mengelola katalog produk (tambah, ubah, dan hapus).
- Mengelola pesanan pembeli.
- Memeriksa pembayaran dan bukti transfer.
- Mengelola data QR pesanan.
- Mengatur informasi toko.

## Teknologi yang Digunakan

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- Provider
- QR Flutter
- Flutter Map
- Geolocator
- Geocoding

## Database dan Backend

Aplikasi menggunakan Firebase Authentication untuk proses autentikasi pengguna dan Cloud Firestore untuk menyimpan data pengguna, produk, pesanan, pembayaran, serta informasi QR profil.

## Screenshot Aplikasi

Screenshot aplikasi disimpan dalam folder `screenshots`.

### Tampilan Pembeli

![Login](screenshots/login.png)

![Beranda](screenshots/beranda.png)

![Detail Produk](screenshots/detail_produk.png)

![Keranjang](screenshots/keranjang.png)

![Checkout](screenshots/checkout.png)

![Riwayat Pesanan](screenshots/riwayat_pesanan.png)

![QR Profil Saya](screenshots/qr_profil.png)

### Tampilan Admin

![Dashboard Admin](screenshots/dashboard_admin.png)

![Katalog Admin](screenshots/katalog_admin.png)

![Pesanan Admin](screenshots/pesanan_admin.png)

![QR Admin](screenshots/qr_admin.png)

## Cara Menjalankan Aplikasi

1. Clone repositori ini.
2. Buka folder proyek menggunakan Visual Studio Code.
3. Jalankan perintah berikut:

   ```bash
   flutter pub get
   ```

4. Siapkan konfigurasi Firebase sesuai proyek.
5. Jalankan aplikasi:

   ```bash
   flutter run
   ```

## Download APK

[Download Aplikasi AmeKey Store](ISI_LINK_RELEASE_GITHUB_DI_SINI)

## Video Demo Aplikasi

[Link Video Demo](ISI_LINK_VIDEO_DI_SINI)

## Pengujian Aplikasi

Pengujian dilakukan menggunakan metode Black Box Testing untuk memastikan fitur-fitur aplikasi berjalan sesuai dengan fungsi yang diharapkan. Pengujian mencakup proses login, registrasi, katalog produk, keranjang, checkout, pembayaran, riwayat pesanan, QR profil, dan pengelolaan data oleh admin.