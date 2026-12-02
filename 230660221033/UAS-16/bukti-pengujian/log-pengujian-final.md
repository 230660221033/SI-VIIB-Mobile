# Bukti Pengujian Final — CeriaReads (`v1.0.0`)

## 1. Hasil Analisis Statis (`flutter analyze`)
Dijalankan pada direktori `UAS-16/final-app`:

```text
PS D:\KULIAH\Semester 7\Pemrograman Aplikasi Bergerak\SI-VIIB-Mobile\UAS-16\final-app> flutter analyze
Analyzing final-app...
No issues found! (ran in 1.8s)
```

## 2. Hasil Pengujian Otomatis (`flutter test`)
Dijalankan pada berkas `test/final_release_test.dart` yang mencakup skenario terintegrasi `TC-01` (daftar awal & filter status), `TC-02` (tambah pengajuan baru), dan `TC-03` (verifikasi persetujuan petugas):

```text
PS D:\KULIAH\Semester 7\Pemrograman Aplikasi Bergerak\SI-VIIB-Mobile\UAS-16\final-app> flutter test
00:05 +1: All tests passed!
```

## 3. Rincian Skenario yang Terverifikasi pada `final_release_test.dart`
1. **Verifikasi Pemuatan Daftar Awal (`TC-01`):** Memastikan aplikasi merender transaksi awal `Filosofi Teras — Henry Manampiring` dan `Laut Bercerita — Leila S. Chudori`.
2. **Verifikasi Pengajuan Baru (`TC-02`):** Mengisi formulir pengajuan dengan data `Siti Aminah` (`siti@ceriareads.org`), judul buku `Bumi Manusia`, dan durasi `10` hari, lalu memverifikasi munculnya kartu `Bumi Manusia` pada daftar utama.
3. **Verifikasi Persetujuan Petugas (`TC-03`):** Memilih transaksi `Laut Bercerita — Leila S. Chudori` (`PMJ-002`), menekan tombol **Setujui**, dan memverifikasi perubahan statusnya menjadi **Disetujui** secara langsung di antarmuka.
4. **Verifikasi Penyaringan Status (`TC-01`):** Menekan chip filter **Menunggu** dan memastikan hanya transaksi berstatus **Menunggu** (`Bumi Manusia`) yang ditampilkan, sementara transaksi yang sudah disetujui tersembunyi.