# Bukti Pengujian dan Log Verifikasi — CeriaReads (`1.0.0-rc.1`)

## 1. Log Keluaran `flutter analyze`
Dijalankan pada direktori `230660221033/tugas-14`:

```text
PS D:\KULIAH\Semester 7\Pemrograman Aplikasi Bergerak\SI-VIIB-Mobile\230660221033\tugas-14> flutter analyze
Analyzing tugas-14...
No issues found! (ran in 1.9s)
```

## 2. Log Keluaran `flutter test`
Dijalankan pada berkas pengujian otomatis `test/integrasi_release_test.dart` (menguji TC-01 dan TC-02):

```text
PS D:\KULIAH\Semester 7\Pemrograman Aplikasi Bergerak\SI-VIIB-Mobile\230660221033\tugas-14> flutter test
00:04 +1: All tests passed!
```

## 3. Rincian Skenario yang Diverifikasi dalam Widget Test
1. **Verifikasi Pemuatan Daftar (`TC-01`):** Memastikan aplikasi merender data awal `Filosofi Teras — Henry Manampiring` setelah `pumpAndSettle()`.
2. **Verifikasi Tambah Pengajuan Terintegrasi (`TC-02`):** Mensimulasikan ketukan tombol `fab_tambah`, pengisian `form_nama`, `form_email`, `form_judul` (`Bumi Manusia`), dan `form_durasi` (`10`), lalu menekan `btn_simpan_form` dan memastikan kartu `Bumi Manusia` tampil pada daftar utama.
3. **Verifikasi Penyaringan Status (`TC-01`):** Mensimulasikan ketukan pada `FilterChip` `'Disetujui'` dan memastikan item berstatus `'Menunggu'` (`Bumi Manusia`) tersembunyi sementara item berstatus `'Disetujui'` tetap tampil.