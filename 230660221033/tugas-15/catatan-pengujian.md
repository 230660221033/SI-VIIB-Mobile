# Catatan Pengujian — CeriaReads

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | CeriaReads |
| Versi atau commit yang diuji | `1.0.0-rc.1` (Folder `230660221033/tugas-14`) |
| Tanggal pengujian | 2 Desember 2026 |
| Target pengujian | Peramban Google Chrome (`flutter run -d chrome`) dan Flutter Test Runner (`flutter test`) |
| Versi Flutter dan Dart | Flutter `3.24+` / Dart `>=3.0.0 <4.0.0` |

## 2. Test Case

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | Menampilkan daftar awal dan melakukan filter status | Aplikasi berjalan pada kondisi awal (2 data bawaan: `PMJ-001` Disetujui, `PMJ-002` Menunggu). | 1. Buka halaman utama.<br>2. Klik chip filter **Disetujui**.<br>3. Klik chip filter **Ditolak**. | 1. Kedua item awal tampil.<br>2. Hanya `PMJ-001` yang tampil.<br>3. Muncul pesan *"Tidak ada data pada filter ini."* dan tombol **Tampilkan Semua**. | Daftar tersaring akurat sesuai status dan tombol **Tampilkan Semua** mengembalikan seluruh daftar. | Lulus |
| TC-02 | Menambahkan pengajuan peminjaman baru (input valid) | Formulir pengajuan terbuka. Data uji: Nama `Siti Aminah`, Email `siti@ceriareads.org`, Judul `Bumi Manusia`, Durasi `10`. | 1. Klik **Ajukan Pinjam**.<br>2. Isi seluruh kolom dengan data uji.<br>3. Klik **Simpan Pengajuan**. | Modal tertutup dan kartu `Bumi Manusia` (`PMJ-003`) langsung muncul di urutan teratas daftar. | Kartu `Bumi Manusia` tampil di urutan teratas dengan badge status **Menunggu** tanpa perlu *reload*. | Lulus |
| TC-03 | Verifikasi persetujuan transaksi pada detail | Transaksi `PMJ-002` berstatus **Menunggu** tersedia di daftar. | 1. Klik kartu `PMJ-002`.<br>2. Pada bagian detail, klik tombol **Setujui**. | Status `PMJ-002` berubah menjadi **Disetujui** baik di panel detail maupun di kartu daftar, dan muncul `SnackBar` konfirmasi. | Status langsung berubah menjadi **Disetujui** dan notifikasi konfirmasi tampil di bagian bawah layar. | Lulus |
| TC-04 | Validasi formulir saat input kosong atau tidak valid | Formulir pengajuan terbuka dalam keadaan kosong. | 1. Kosongkan kolom nama dan judul, isi durasi `25`.<br>2. Klik **Simpan Pengajuan**. | Pengajuan ditolak dan muncul pesan error validasi di bawah kolom yang salah. | Muncul pesan *"Minimal 3 karakter"*, *"Email tidak valid"*, *"Judul wajib diisi"*, dan *"Rentang 1-14 hari"*; data tidak tersimpan. | Lulus |
| TC-05 | Penanganan keadaan gagal koneksi (*error state*) | Halaman utama dalam keadaan normal. | 1. Klik ikon **Simulasi Error** (`wifi_off`) di `AppBar`.<br>2. Klik tombol **Coba Lagi**. | 1. Muncul ikon awan silang beserta pesan error koneksi.<br>2. Setelah klik **Coba Lagi**, daftar data kembali normal. | Pesan error tampil tanpa *crash*, dan tombol **Coba Lagi** berhasil memuat ulang daftar transaksi. | Lulus |
| TC-06 | Responsivitas tata letak pada lebar sempit (400px) dan lebar (900px) | Aplikasi terbuka di Google Chrome. | 1. Ubah lebar jendela ke `400px` dan buka detail item.<br>2. Perlebar jendela ke `900px`. | 1. Pada `400px` tampil 1 kolom tanpa *overflow* dan detail terbuka sebagai modal.<br>2. Pada `900px` tampil 2 kolom berdampingan. | Perpindahan tata letak berjalan mulus tanpa peringatan `RenderFlex overflowed`. | Lulus |
| TC-07 | Pemasangan dan pengujian build APK pada perangkat Android fisik | Berkas `app-release.apk` dan perangkat Android fisik yang terhubung USB debugging. | Jalankan `flutter build apk --release` dan pasang ke perangkat Android. | Aplikasi terpasang dan berjalan pada perangkat Android fisik. | Perangkat keras Android fisik dan Android SDK belum dikonfigurasi pada lingkungan pengujian saat ini. | Belum diuji |

## 3. Bukti Pengujian

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01, TC-02 | `bukti-pengujian/log-verifikasi-dan-uji.md` | Keluaran eksekusi otomatis `flutter test` (`00:04 +1: All tests passed!`) yang memverifikasi pemuatan daftar awal, penambahan pengajuan `Bumi Manusia`, dan penyaringan `FilterChip`. |
| TC-01 s/d TC-06 | `bukti-pengujian/log-verifikasi-dan-uji.md` | Keluaran analisis statis `flutter analyze` (`No issues found!`) serta catatan verifikasi antarmuka pada peramban Google Chrome. |

## 4. Pemeriksaan Project

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil (`Got dependencies!`) | Tidak ada konflik versi paket pada `pubspec.yaml`. |
| `flutter analyze` | `No issues found! (ran in 1.9s)` | Seluruh berkas di `lib/` dan `test/` bersih dari error maupun peringatan linter. |
| `flutter test` | `00:04 +1: All tests passed!` | Skenario widget test integrasi pada `test/integrasi_release_test.dart` lulus 100%. |
| Menjalankan alur utama | Berhasil pada `flutter run -d chrome` | Alur tambah pengajuan, lihat detail, ubah status, filter, dan responsivitas berjalan sesuai spesifikasi. |

## 5. Batasan Pengujian

* **Target Android fisik / Emulator (`TC-07`):** Belum diuji secara langsung karena lingkungan pengembangan difokuskan pada target Flutter Web (Google Chrome). Status dicatat sebagai **Belum diuji** dan dimasukkan ke dalam daftar tindak lanjut sebelum finalisasi UAS.
* **Persistensi data lintas sesi:** Karena penyimpanan masih menggunakan *in-memory repository*, pengujian ketahanan data setelah aplikasi ditutup belum dilakukan.

## 6. Catatan

Seluruh hasil pada tabel di atas dicatat berdasarkan eksekusi nyata pada project `tugas-14` (`1.0.0-rc.1`). Skenario yang belum dapat dijalankan pada perangkat Android fisik ditandai secara jujur sebagai **Belum diuji** dan dijadwalkan pada dokumen `tindak-lanjut.md`.