# Pemetaan Kebutuhan dan Keputusan Teknis — CeriaReads

## 1. Pemetaan Kebutuhan Fungsional ke Implementasi

| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:------------------|:-------|:-------------------|
| Anggota dan petugas dapat melihat daftar seluruh pengajuan peminjaman buku beserta statusnya. | Halaman Utama (`HalamanUtamaTerintegrasi` — widget `_bangunDaftar` pada `lib/main.dart`) | Selesai | Menampilkan judul buku, ID transaksi, nama peminjam, dan `Chip` status yang diambil dari `CeriaReadsRepository`. |
| Petugas dapat menyaring daftar pengajuan berdasarkan status pemrosesan. | Baris `FilterChip` (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`) pada `lib/main.dart` | Selesai | Menyaring daftar melalui getter `_daftarTersaring` tanpa mengubah sumber data asli di repository. |
| Anggota dapat mengajukan peminjaman buku baru dengan validasi input yang aman. | Modal Form Pengajuan (`_bukaForm` pada `lib/main.dart`) | Selesai | Memvalidasi panjang nama (min. 3 karakter), format email (`@`), judul wajib isi, dan rentang durasi (1–14 hari) sebelum disimpan. |
| Petugas dapat memeriksa rincian transaksi dan memperbarui status persetujuan. | Panel Detail (layar lebar) & Modal Bottom Sheet Detail (layar sempit) — `_bangunDetail` | Selesai | Menggunakan `id` transaksi unik (`PMJ-001`, dst.) untuk mengubah status melalui `_ubahStatus()` dan langsung menyinkronkan daftar. |
| Tampilan aplikasi menyesuaikan ukuran layar perangkat mobile maupun desktop/web tanpa *overflow*. | `LayoutBuilder` pada method `build()` di `lib/main.dart` | Selesai | Beralih otomatis ke tata letak 1 kolom pada lebar `< 720px` dan 2 kolom berdampingan pada lebar `>= 720px`. |
| Penyimpanan data peminjaman secara permanen ke server database eksternal. | Integrasi REST API backend produksi | Sebagian | Pada `1.0.0-rc.1` baru menggunakan repository memori terpusat (`CeriaReadsRepository`) dengan simulasi jeda asinkron (`Future.delayed`). |

## 2. Diagram Arsitektur Project

```mermaid
flowchart TB
    UI[HalamanUtamaTerintegrasi & Widget Form/Detail] -->|Memicu aksi & membaca state| STATE[State Halaman: _daftar, _filter, _idTerpilih]
    STATE -->|Memanggil ambilSemua, tambahPengajuan, ubahStatus| REPO[CeriaReadsRepository: Sumber Data Tunggal]
    REPO -->|Mengelola daftar objek| MODEL[Model PeminjamanBuku & enum StatusPeminjaman]
```

## 3. Keputusan Teknis Utama

### Keputusan 1: Penyeragaman Kontrak Data dengan `PeminjamanBuku` dan `enum StatusPeminjaman`
* **Kebutuhan:** Halaman daftar, panel detail, form input, dan fitur filter membutuhkan representasi data transaksi peminjaman dan status yang konsisten di seluruh alur aplikasi.
* **Keputusan:** Membuat satu kelas model `PeminjamanBuku` yang bersifat *immutable* (dilengkapi method `copyWith`) serta mendefinisikan status menggunakan `enum StatusPeminjaman` (`menunggu`, `disetujui`, `ditolak`) pada `lib/models/peminjaman_model.dart`.
* **Alasan:** Penggunaan tipe `enum` mencegah kesalahan pengetikan teks status (*typo*) antarhalaman dibandingkan menggunakan `String` bebas, sedangkan `copyWith` memastikan pembaruan status menghasilkan salinan objek baru yang aman bagi manajemen *state* Flutter.
* **Konsekuensi:** Setiap penambahan atribut baru pada proses bisnis peminjaman cukup dilakukan di satu berkas model saja, sehingga seluruh halaman langsung mengikuti struktur yang sama.

### Keputusan 2: Penggunaan `LayoutBuilder` dengan Titik Henti 720 Piksel
* **Kebutuhan:** Aplikasi harus dapat digunakan dengan nyaman baik pada layar ponsel sempit (400 piksel) maupun layar tablet/peramban desktop lebar (900 piksel ke atas) tanpa menimbulkan galat `RenderFlex overflowed`.
* **Keputusan:** Membungkus area konten utama dengan `LayoutBuilder` dan menetapkan titik henti (*breakpoint*) `constraints.maxWidth >= 720` untuk memisahkan mode tampilan 1 kolom dan 2 kolom.
* **Alasan:** `LayoutBuilder` membaca lebar ruang aktual yang tersedia pada induk widget, sehingga lebih akurat dibandingkan mendeteksi jenis platform atau orientasi layar saja (misalnya saat jendela Chrome di desktop diperkecil menjadi setengah layar).
* **Konsekuensi:** Pengembang perlu menyediakan dua jalur tampilan detail (panel permanen di sisi kanan untuk layar lebar, dan `showModalBottomSheet` untuk layar sempit), namun pengalaman pengguna menjadi jauh lebih rapi di semua ukuran layar.