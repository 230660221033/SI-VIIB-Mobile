# Dokumentasi Penggunaan — CeriaReads

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | CeriaReads (Layanan Peminjaman Buku Panti Baca Ceria) |
| Masalah yang diselesaikan | Pencatatan peminjaman buku manual rentan hilang, sulit melacak status persetujuan pengajuan, serta berisiko terjadi duplikasi entri dan input tidak valid. |
| Pengguna utama | Anggota pembaca dan petugas pengelola literasi Panti Baca Ceria |
| Fungsi utama | Menampilkan daftar pengajuan peminjaman, menyaring status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`), melihat detail transaksi, memverifikasi persetujuan/penolakan oleh petugas, dan mengajukan peminjaman buku baru tervalidasi. |
| Versi yang didokumentasikan | `1.0.0-rc.1` |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | Versi 3.24.0 atau lebih baru (mendukung Material 3) | `flutter --version` |
| Dart | Versi `>=3.0.0 <4.0.0` | `dart --version` |
| Android SDK | Opsional untuk pengujian Web; wajib jika membangun APK Android | `flutter doctor` |
| Emulator atau perangkat | Peramban Google Chrome (target utama teruji) atau Emulator Android | `flutter devices` |
| Akses API | Tidak memerlukan koneksi internet eksternal untuk alur utama karena menggunakan `CeriaReadsRepository` lokal (*in-memory*) | Tidak ada konfigurasi token tambahan |
| Akun uji | Tidak diperlukan layar login terpisah pada versi `1.0.0-rc.1` | Langsung masuk ke halaman utama terintegrasi |

## 3. Cara Menjalankan

Jalankan perintah berikut secara berurutan pada lingkungan bersih dari direktori root repository:

```bash
git clone [https://github.com/PBWFEND/SI-VIIB-Mobile.git](https://github.com/PBWFEND/SI-VIIB-Mobile.git)
cd SI-VIIB-Mobile
git checkout 230660221033
cd 230660221033/tugas-14
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk membuat build release Web:

```bash
flutter build web --release
```

*(Catatan: Untuk target Android, perintah `flutter build apk --release` memerlukan instalasi Android SDK yang aktif pada mesin penguji.)*

**Catatan hasil setiap perintah:**
* `flutter pub get`: Berhasil mengunduh seluruh dependensi tanpa pesan error.
* `flutter analyze`: Menghasilkan `No issues found! (ran in 1.9s)`.
* `flutter test`: Menghasilkan `00:04 +1: All tests passed!`.
* `flutter run -d chrome`: Membuka aplikasi CeriaReads pada jendela Google Chrome tanpa error konsol.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| Akun uji | Tidak memerlukan kredensial login | Aplikasi langsung memuat peran petugas/anggota pada satu alur terintegrasi. |
| Kredensial uji | Tidak ada | Tidak ada API key, password, maupun token rahasia yang disimpan di kode sumber. |
| Data awal | 2 transaksi bawaan (`PMJ-001` status Disetujui dan `PMJ-002` status Menunggu) | Dimuat otomatis dari `CeriaReadsRepository` saat aplikasi dibuka; untuk mengatur ulang ke kondisi awal, cukup tekan tombol *Refresh* pada peramban (`F5`). |

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Jalankan aplikasi (`flutter run -d chrome`) dan tunggu proses pemuatan selesai. | Halaman utama **CeriaReads — Candidate Release** tampil dengan 2 kartu transaksi awal (`Filosofi Teras` dan `Laut Bercerita`) serta deretan chip filter status di bagian atas. | `bukti-pengujian/log-verifikasi-dan-uji.md` (Skenario TC-01) |
| 2 | Klik tombol **Ajukan Pinjam** di pojok kanan bawah layar. | Muncul *modal bottom sheet* berisi formulir pengajuan baru (Nama Peminjam, Email Anggota, Judul Buku, dan Durasi Pinjam 1–14 Hari). | `bukti-pengujian/log-verifikasi-dan-uji.md` (Skenario TC-02) |
| 3 | Isi seluruh kolom dengan data valid (misalnya Nama: `Siti Aminah`, Email: `siti@ceriareads.org`, Judul: `Bumi Manusia`, Durasi: `10`), lalu klik **Simpan Pengajuan**. | Modal tertutup otomatis, muncul notifikasi `SnackBar`, dan kartu transaksi baru (`PMJ-003`) langsung tampil di daftar paling atas dengan status **Menunggu**. | `bukti-pengujian/log-verifikasi-dan-uji.md` (Skenario TC-02) |
| 4 | Klik salah satu kartu transaksi di daftar (misalnya `PMJ-002`), lalu klik tombol **Setujui** atau **Tolak**. | Pada layar lebar (`>= 720px`) panel detail tampil di sisi kanan; pada layar sempit (`< 720px`) terbuka modal detail. Setelah tombol ditekan, status transaksi langsung berubah di detail maupun di daftar utama. | `bukti-pengujian/log-verifikasi-dan-uji.md` (Skenario TC-03) |
| 5 | Klik salah satu chip filter status di atas daftar (misalnya **Disetujui** atau **Ditolak**). | Daftar hanya menampilkan transaksi sesuai status terpilih. Jika tidak ada data yang cocok, tampil pesan keadaan kosong beserta tombol **Tampilkan Semua**. | `bukti-pengujian/log-verifikasi-dan-uji.md` (Skenario TC-04) |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|:------------|:-------|:-------------|:-----------|
| Sumber data terpusat | `lib/services/ceriareads_repository.dart` | `CeriaReadsRepository` (*in-memory list*) | Menyimpan dan menyinkronkan data `PeminjamanBuku` antarhalaman tanpa memerlukan URL endpoint eksternal. |
| Tema & Skema Warna | `lib/main.dart` (`ThemeData`) | `ColorScheme.fromSeed(seedColor: Color(0xFF4F46E5))` | Mengatur palet warna Material 3 dan kontras teks secara terpusat. |
| Titik henti responsif | `lib/main.dart` (`LayoutBuilder`) | `constraints.maxWidth >= 720` | Menentukan perpindahan otomatis antara tata letak 1 kolom (mobile) dan 2 kolom (tablet/desktop). |

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|:--------|:-----------|:------------------------|:------------------------|
| Penyimpanan lokal sementara (*in-memory*) | Data baru yang ditambahkan akan kembali ke 2 data awal apabila aplikasi ditutup atau peramban dimuat ulang sepenuhnya. | Google Chrome (`flutter run -d chrome`) dan lingkungan `flutter_test` | Persistensi database backend (REST API/SQLite) |
| Pengujian perangkat keras Android fisik | Kompilasi dan pengujian antarmuka diverifikasi pada peramban Chrome dengan simulasi lebar layar 400px dan 900px. | Web Chrome (400px & 900px) | Emulator Android dan perangkat fisik Android (`flutter build apk --release`) |
| Simulasi lampiran foto | Nama file lampiran foto (`sampul_buku.jpg`) diisi otomatis sebagai penanda kontrak model data pada alur terintegrasi. | Validasi struktur model `PeminjamanBuku` | Pemilih file/kamera langsung (`image_picker`) pada perangkat fisik |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Muncul pesan *"Target file lib\main.dart not found"* saat menjalankan `flutter run` | Terminal masih berada di root repository (`SI-VIIB-Mobile`), bukan di dalam folder project Flutter. | Pindah direktori menggunakan perintah `cd 230660221033/tugas-14` sebelum menjalankan perintah Flutter. |
| Muncul layar error *"Koneksi ke server terputus. Periksa jaringan lalu coba lagi."* | Ikon simulasi error (`wifi_off`) di pojok kanan atas `AppBar` tertekan secara sengaja. | Tekan tombol **Coba Lagi** di tengah layar atau ikon *refresh* di `AppBar` untuk memulihkan data. |
| Tombol **Simpan Pengajuan** tidak merespons saat ditekan | Terdapat kolom formulir yang masih kosong atau format input melanggar aturan validasi (nama < 3 karakter, email tanpa `@`, atau durasi di luar 1–14 hari). | Periksa pesan peringatan berwarna merah di bawah masing-masing kolom formulir dan perbaiki isiannya. |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| Aplikasi | `1.0.0-rc.1` (Candidate Release) |
| Flutter | `3.24+` |
| Dart | `>=3.0.0 <4.0.0` |
| Tanggal dokumentasi | 2 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Tangkapan layar / catatan bukti sesuai versi aplikasi yang diuji.
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [x] Langkah-langkah telah diverifikasi ulang dari awal hingga akhir oleh penulis.