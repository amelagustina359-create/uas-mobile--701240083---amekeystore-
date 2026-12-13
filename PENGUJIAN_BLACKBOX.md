# DOKUMENTASI PENGUJIAN BLACK-BOX AMEKEY STORE

## 1. Tujuan Pengujian

Pengujian Black-Box dilakukan untuk memastikan setiap fitur pada aplikasi AmeKey Store dapat berjalan sesuai dengan fungsi yang diharapkan. Pengujian dilakukan dengan memberikan masukan kepada aplikasi dan mengamati hasil yang ditampilkan.

## 2. Hasil Pengujian

| No. | Fitur | Skenario Pengujian | Hasil Aktual | Status |
|---|---|---|---|---|
| 1 | Login | Memasukkan email dan password yang benar. | Pengguna berhasil masuk ke halaman utama sesuai hak akses. | Berhasil |
| 2 | Login | Memasukkan email atau password yang salah. | Aplikasi menampilkan pesan kesalahan. | Berhasil |
| 3 | Registrasi | Mengisi formulir pendaftaran dengan data valid. | Akun berhasil dibuat. | Berhasil |
| 4 | Katalog | Membuka halaman beranda. | Daftar produk dan gambar berhasil ditampilkan. | Berhasil |
| 5 | Detail Produk | Membuka salah satu produk. | Informasi produk berhasil ditampilkan. | Berhasil |
| 6 | Keranjang | Menambahkan produk ke keranjang. | Produk masuk dan total harga diperbarui. | Berhasil |
| 7 | Keranjang | Mengubah jumlah atau menghapus produk. | Jumlah dan total harga diperbarui. | Berhasil |
| 8 | Checkout | Mengisi data pesanan dan melakukan checkout. | Pesanan berhasil dibuat dan disimpan. | Berhasil |
| 9 | Riwayat Pesanan | Membuka halaman riwayat. | Data pesanan pengguna berhasil ditampilkan. | Berhasil |
| 10 | Admin | Menambah, mengubah, menghapus produk, dan melihat pesanan. | Pengelolaan data berhasil dilakukan. | Berhasil |
| 11 | Pembayaran | Mengirim bukti pembayaran transfer. | Bukti pembayaran berhasil disimpan dan dapat diperiksa admin. | Berhasil |
| 12 | QR Profil | Membuka halaman QR Profil. | QR Profil berhasil ditampilkan. | Berhasil |
| 13 | Penyimpanan Keranjang | Menambahkan produk, logout, lalu login kembali. | Isi keranjang tetap tersimpan. | Berhasil |
| 14 | Logout | Menyetujui konfirmasi keluar akun. | Pengguna berhasil keluar dan kembali ke halaman login. | Berhasil |

## 3. Kesimpulan

Berdasarkan hasil pengujian, sebanyak 14 skenario Black-Box Testing pada aplikasi AmeKey Store dinyatakan berhasil. Pengujian mencakup fitur autentikasi, katalog produk, detail produk, keranjang, checkout, riwayat pesanan, pembayaran, QR Profil, dan pengelolaan data admin.

Hasil tersebut menunjukkan bahwa fitur-fitur yang diuji telah berjalan sesuai dengan fungsi yang diharapkan.

## 4. Dokumentasi Pengujian

Screenshot hasil pengujian dapat dilihat pada folder `screenshots` yang terdapat di dalam folder `docs`.
