# CeriaReads (`v1.0.0` — Final Release UAS)

| | |
|:--|:--|
| **Nama Mahasiswa** | Yelly Ambarwaty |
| **NIM** | 230660221033 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Versi Aplikasi** | `1.0.0` (Final Release — Milestone M10) |

## 1. Deskripsi Project
**CeriaReads** adalah aplikasi bergerak berbasis Flutter dan Material 3 untuk mengelola layanan peminjaman buku pada komunitas literasi **Panti Baca Ceria** di Kabupaten Sumedang. Aplikasi ini menggantikan pencatatan peminjaman manual dengan alur digital terintegrasi yang mencakup pengajuan peminjaman tervalidasi, pemantauan daftar transaksi, penyaringan status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`), serta verifikasi persetujuan atau penolakan oleh petugas secara *real-time*.

## 2. Prasyarat dan Dependensi
* **Flutter SDK:** Versi `3.24.0` atau lebih baru
* **Dart SDK:** Versi `>=3.0.0 <4.0.0`
* **Target Perangkat Teruji:** Google Chrome (`flutter run -d chrome`) dan Flutter Test Runner (`flutter test`)
* **Dependensi Utama (`final-app/pubspec.yaml`):**
  * `flutter` (SDK)
  * `flutter_test` (SDK — *dev_dependencies*)
  * `flutter_lints: ^3.0.0` (*dev_dependencies*)

## 3. Cara Menjalankan Project
Jalankan perintah berikut dari direktori root repository (`SI-VIIB-Mobile`):

```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221033
cd UAS-16/final-app
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk menghasilkan berkas rilis Web:
```bash
flutter build web --release
```

## 4. Fitur Utama (`v1.0.0`)
1. **Daftar Transaksi Terintegrasi:** Menampilkan seluruh data peminjaman buku dari satu sumber data terpusat (`CeriaReadsRepository`).
2. **Penyaringan Status Real-Time:** Menyaring daftar berdasarkan status `Semua`, `Menunggu`, `Disetujui`, dan `Ditolak` menggunakan `FilterChip`, dilengkapi penanganan keadaan kosong (*empty state*).
3. **Formulir Pengajuan Tervalidasi:** Input peminjaman buku baru dengan validasi panjang nama (minimal 3 karakter), format email (`@`), judul wajib isi, dan durasi pinjam (1–14 hari).
4. **Verifikasi Detail oleh Petugas:** Memperbarui status pengajuan menjadi **Disetujui** atau **Ditolak** berdasarkan `id` unik transaksi yang langsung tersinkronisasi ke halaman daftar.
5. **Antarmuka Adaptif & Aksesibel:** Menggunakan `LayoutBuilder` (1 kolom pada lebar `< 720px` dan 2 kolom pada lebar `>= 720px`), tema Material 3, target sentuh minimal 48px, serta `tooltip` pada ikon aksi.

## 5. Versi dan Batasan Project
* **Versi Final:** `1.0.0` (Peningkatan dari `1.0.0-rc.1` dengan penambahan cakupan pengujian otomatis pada alur verifikasi persetujuan/penolakan petugas).
* **Batasan yang Diketahui:**
  * Penyimpanan data menggunakan repository memori terpusat (*in-memory*) untuk simulasi mandiri tanpa ketergantungan server eksternal; data kembali ke kondisi awal saat aplikasi dimuat ulang.
  * Pengujian fungsional dan build rilis diverifikasi pada target Flutter Web (Google Chrome) dan pengujian otomatis `flutter test`; kompilasi serta pengujian pada perangkat fisik Android (`flutter build apk --release`) dijadwalkan sebagai pengembangan lanjutan.

## 6. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: Sedikit membantu. Seluruh pengembangan kode final, perancangan arsitektur, penyusunan laporan akhir, dan verifikasi pengujian dilakukan secara mandiri oleh penulis kemudian diberi sedikit penjelasan oleh Gemini.

## 7. Dokumentasi Hasil
