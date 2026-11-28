# PPM Sesi 2 - Product & Profile App

Aplikasi Flutter sederhana untuk tugas **Pemrograman Perangkat Mobile (PPM) Sesi 2** yang menampilkan halaman **Product & Profile**.

## Identitas Mahasiswa
- **Nama:** Ratu Fawwaz
- **NIM:** 20240040288
- **Prodi/Kelas:** Teknik Informatika - TI24

## Fitur yang Diimplementasikan
1. **AppBar** bertuliskan `PPM Sesi 2 - Ratu Fawwaz (20240040288)` dengan warna tema **Teal**.
2. **Kartu Profil Mahasiswa (`StatelessWidget`)** menampilkan Nama, NIM, Prodi/Kelas, ikon profil, dan 5 ikon bintang.
3. **Banner Promo (`Stack` & `Positioned`)** dengan badge diskon dan elemen dekoratif.
4. **Kartu Produk (`StatefulWidget`)** menampilkan:
   - Placeholder gambar produk, nama produk, harga satuan, dan kategori produk.
   - Tombol **Favorite** (ikon hati berubah dan jumlah like bertambah/berkurang saat ditekan).
   - Tombol **`-`** dan **`+`** untuk mengatur jumlah produk (minimal 1) dengan **total harga** yang otomatis berubah.
   - Tombol **Tambah ke Keranjang** yang menampilkan **SnackBar**.

## Cara Menjalankan
```bash
flutter pub get
flutter run
```

## Screenshot Hasil Aplikasi
> Simpan screenshot hasil aplikasi Anda di folder `screenshots/app_preview.png`, lalu gambar di bawah ini akan otomatis tampil di GitHub.

![Screenshot Aplikasi](screenshots/app_preview.png)
