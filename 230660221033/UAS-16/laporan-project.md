# Laporan Project Akhir Individu — Pemrograman Aplikasi Bergerak

| | |
|:--|:--|
| **Nama Mahasiswa** | Yelly Ambarwaty |
| **NIM** | 230660221033 |
| **Kelas** | SI-VIIB |
| **Tanggal Pengumpulan** | 2 Desember 2026 |

---

## 1. Judul
**CeriaReads: Aplikasi Layanan Pengajuan dan Verifikasi Peminjaman Buku Berbasis Mobile**

---

## 2. Pendahuluan
Project ini ditujukan bagi **anggota pembaca dan petugas pengelola komunitas literasi Panti Baca Ceria** yang mengalami **kendala pencatatan peminjaman buku secara manual sehingga riwayat peminjaman sulit dilacak, rawan terjadi kesalahan input data, dan status persetujuan tidak transparan**. Aplikasi membantu pengguna untuk **mengajukan peminjaman buku secara terstruktur serta memantau dan memverifikasi status transaksi secara cepat** melalui fitur **daftar peminjaman terintegrasi, penyaringan status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`), formulir pengajuan tervalidasi, dan panel verifikasi petugas yang responsif**.

---

## 3. Metodologi

### 3.1 Kebutuhan
Kebutuhan sistem dirumuskan berdasarkan analisis proses bisnis layanan peminjaman buku pada tahap awal perancangan (Tugas 1–5) dan disempurnakan selama tahap integrasi (Tugas 14–15):

| ID | Kebutuhan Utama | Prioritas | Sumber Kebutuhan |
|:---|:----------------|:---------:|:-----------------|
| `F-01` | Menampilkan daftar pengajuan peminjaman buku beserta informasi peminjam dan statusnya. | Tinggi | Observasi alur pencatatan petugas Panti Baca Ceria |
| `F-02` | Menyaring daftar pengajuan berdasarkan kategori status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`). | Tinggi | Kebutuhan petugas untuk memilah pengajuan yang belum diproses |
| `F-03` | Mengajukan peminjaman buku baru melalui formulir dengan validasi input (nama, email, judul, durasi 1–14 hari). | Tinggi | Kebutuhan anggota pembaca & pencegahan data tidak valid |
| `F-04` | Melihat rincian transaksi dan memperbarui status persetujuan (`Setujui` atau `Tolak`) oleh petugas. | Tinggi | Kebutuhan otorisasi peminjaman oleh pengelola |
| `F-05` | Menyesuaikan tata letak layar pada perangkat sempit (mobile) maupun lebar (tablet/web) tanpa *overflow*. | Sedang | Standar kegunaan (*usability*) lintas ukuran perangkat |
| `F-06` | Menangani keadaan memuat (*loading*), data kosong (*empty*), dan gangguan koneksi (*error*) secara informatif. | Sedang | Standar keandalan antarmuka aplikasi bergerak |

### 3.2 Rancangan dan Keputusan Teknis
Arsitektur aplikasi dirancang memisahkan lapisan tampilan (*UI widgets*), pengelolaan keadaan layar (*state*), lapisan layanan data (*repository*), dan kontrak model data:

```mermaid
flowchart TB
    UI[HalamanUtamaTerintegrasi & Modal Form/Detail] -->|Aksi pengguna & render state| STATE[State Halaman: _daftar, _filter, _idTerpilih]
    STATE -->|ambilSemua, tambahPengajuan, ubahStatus| REPO[CeriaReadsRepository: Sumber Data Tunggal]
    REPO -->|Manipulasi entitas| MODEL[Model PeminjamanBuku & enum StatusPeminjaman]
```

**Keputusan Teknis Utama:**
1. **Penyeragaman Model Data:** Untuk memenuhi kebutuhan konsistensi data antarhalaman (`F-01` hingga `F-04`), saya memilih **menggunakan satu kelas model *immutable* `PeminjamanBuku` dan `enum StatusPeminjaman` yang dikelola oleh `CeriaReadsRepository`** karena **mencegah ketidaksesuaian tipe data maupun kesalahan penulisan status antarhalaman**. Konsekuensinya, **seluruh perubahan data pada panel detail atau formulir langsung tersinkronisasi otomatis ke halaman daftar tanpa duplikasi variabel**.
2. **Tata Letak Adaptif dengan `LayoutBuilder`:** Untuk memenuhi kebutuhan kenyamanan tampilan lintas ukuran layar (`F-05`), saya memilih **menggunakan `LayoutBuilder` dengan titik henti `720 piksel`** karena **mampu mendeteksi lebar ruang aktual yang tersedia pada widget induk secara dinamis**. Konsekuensinya, **aplikasi menampilkan tata letak 1 kolom dengan detail berbentuk *modal bottom sheet* pada layar sempit (`400px`) dan beralih menjadi tata letak 2 kolom berdampingan pada layar lebar (`900px`) tanpa galat `RenderFlex overflowed`**.
3. **Standar Tema Material 3 dan Aksesibilitas:** Untuk memenuhi kenyamanan interaksi pengguna, saya memilih **menggunakan `ColorScheme.fromSeed` Material 3, ukuran tombol minimal 48 piksel, serta `tooltip` pada ikon aksi** karena **menjamin rasio kontras teks yang terbaca jelas dan mencegah salah tekan pada layar sentuh**. Konsekuensinya, **seluruh komponen tombol memiliki area sentuh seragam yang ramah pengguna**.

### 3.3 Implementasi
Seluruh rancangan diimplementasikan pada folder `UAS-16/final-app/` yang terdiri atas:
* `lib/models/peminjaman_model.dart`: Mendefinisikan kontrak data `PeminjamanBuku`, method `copyWith()`, dan `enum StatusPeminjaman` untuk memenuhi `F-01`–`F-04`.
* `lib/services/ceriareads_repository.dart`: Menyediakan lapisan penyimpanan terpusat (`ambilSemua`, `tambahPengajuan`, `ubahStatus`) dengan simulasi pemrosesan asinkron untuk memenuhi `F-01`–`F-04` dan `F-06`.
* `lib/main.dart`: Mengimplementasikan `HalamanUtamaTerintegrasi` yang menggabungkan daftar kartu transaksi, baris `FilterChip`, modal formulir tervalidasi, panel/modal detail verifikasi petugas, serta tata letak responsif `LayoutBuilder` untuk memenuhi `F-01`–`F-06`.
* `test/final_release_test.dart`: Mengimplementasikan pengujian widget otomatis yang memverifikasi seluruh alur utama mulai dari pemuatan daftar, pengajuan baru, persetujuan petugas, hingga penyaringan status.

---

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|:-------------|:----------|:------------------|:-------|:------|
| `F-01` | Menampilkan daftar pengajuan peminjaman buku beserta informasi peminjam dan statusnya. | Halaman Utama (`HalamanUtamaTerintegrasi` — widget `_bangunDaftar` pada `lib/main.dart`) | Selesai | `TC-01` (`bukti-pengujian/log-pengujian-final.md`) |
| `F-02` | Menyaring daftar pengajuan berdasarkan kategori status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`). | Baris `FilterChip` dan getter `_daftarTersaring` pada `lib/main.dart` | Selesai | `TC-01` (`bukti-pengujian/log-pengujian-final.md`) |
| `F-03` | Mengajukan peminjaman buku baru melalui formulir dengan validasi input. | Modal Form Pengajuan (`_bukaForm` dengan `GlobalKey<FormState>` pada `lib/main.dart`) | Selesai | `TC-02` & `TC-04` (`bukti-pengujian/log-pengujian-final.md`) |
| `F-04` | Melihat rincian transaksi dan memperbarui status persetujuan (`Setujui` / `Tolak`) oleh petugas. | Panel Detail & Modal Bottom Sheet Detail (`_bangunDetail` dan `_ubahStatus` pada `lib/main.dart`) | Selesai | `TC-03` (`bukti-pengujian/log-pengujian-final.md`) |
| `F-05` | Menyesuaikan tata letak layar pada perangkat sempit maupun lebar tanpa *overflow*. | `LayoutBuilder` (`constraints.maxWidth >= 720`) pada `lib/main.dart` | Selesai | `TC-06` (`bukti-pengujian/log-pengujian-final.md`) |
| `F-06` | Menangani keadaan memuat, data kosong, dan gangguan koneksi secara informatif. | Indikator `CircularProgressIndicator`, state kosong + tombol **Tampilkan Semua**, dan error state + tombol **Coba Lagi** | Selesai | `TC-01` & `TC-05` (`bukti-pengujian/log-pengujian-final.md`) |

### Implementasi Fitur
1. **Pengelolaan Daftar dan Penyaringan Status (`F-01`, `F-02`):** Pengguna langsung melihat kartu transaksi peminjaman yang memuat judul buku, kode ID transaksi, nama peminjam, dan label status. Penggunaan `FilterChip` memungkinkan penyaringan instan berdasarkan status tanpa mengubah data sumber di repository.
2. **Pengajuan Peminjaman Tervalidasi (`F-03`):** Menekan tombol **Ajukan Pinjam** membuka formulir yang memvalidasi setiap masukan secara ketat sebelum memanggil `_repo.tambahPengajuan()`. Data baru langsung muncul di urutan teratas daftar dengan status awal **Menunggu**.
3. **Verifikasi Detail Petugas (`F-04`):** Memilih kartu transaksi menampilkan rincian lengkap peminjam, durasi, dan lampiran. Petugas dapat menekan tombol **Setujui** atau **Tolak**; perubahan status langsung memperbarui objek melalui `copyWith` dan menampilkan konfirmasi `SnackBar`.
4. **Responsivitas dan Penanganan Keadaan Antarmuka (`F-05`, `F-06`):** Tata letak beradaptasi mulus pada lebar `400px` dan `900px`, serta menyediakan pemulihan cepat saat daftar filter kosong maupun saat terjadi simulasi gangguan koneksi.

### Hasil Pengujian

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| `TC-01` | Membuka halaman utama dan menekan chip filter **Disetujui** serta **Ditolak**. | Data awal tampil; filter menyaring item sesuai status, dan saat kosong tampil pesan beserta tombol **Tampilkan Semua**. | Seluruh data awal tampil, penyaringan berjalan akurat, dan tombol **Tampilkan Semua** memulihkan daftar. | Lulus | `log-pengujian-final.md` (Widget Test & Chrome) |
| `TC-02` | Menekan **Ajukan Pinjam**, mengisi formulir dengan data valid (`Siti Aminah`, `Bumi Manusia`, `10` hari), lalu menekan **Simpan Pengajuan**. | Modal tertutup dan transaksi baru (`PMJ-003`) langsung muncul di daftar utama berstatus **Menunggu**. | Kartu `Bumi Manusia` langsung tampil di daftar teratas dengan status **Menunggu**. | Lulus | `log-pengujian-final.md` (Widget Test & Chrome) |
| `TC-03` | Memilih transaksi berstatus **Menunggu** (`PMJ-002`) dan menekan tombol **Setujui** pada tampilan detail. | Status transaksi berubah menjadi **Disetujui** baik pada tampilan detail maupun kartu daftar utama. | Status `PMJ-002` langsung berubah menjadi **Disetujui** dan muncul notifikasi `SnackBar`. | Lulus | `log-pengujian-final.md` (Widget Test & Chrome) |
| `TC-04` | Mengirim formulir pengajuan dengan kolom nama/judul kosong dan durasi `25` hari. | Pengajuan ditolak dan pesan peringatan validasi tampil di bawah masing-masing kolom yang tidak valid. | Pesan validasi tampil pada seluruh kolom yang salah dan data tidak tersimpan. | Lulus | `log-pengujian-final.md` (Uji Chrome) |
| `TC-05` | Menekan ikon **Simulasi Error** (`wifi_off`) di `AppBar`, lalu menekan tombol **Coba Lagi**. | Muncul tampilan error koneksi; setelah menekan **Coba Lagi**, daftar data dimuat kembali secara normal. | Tampilan error muncul tanpa *crash* dan tombol **Coba Lagi** memulihkan data. | Lulus | `log-pengujian-final.md` (Uji Chrome) |
| `TC-06` | Mengubah ukuran lebar jendela peramban ke `400px` dan `900px` saat membuka daftar dan detail transaksi. | Tampilan beralih otomatis antara 1 kolom (`400px`) dan 2 kolom (`900px`) tanpa peringatan *overflow*. | Tata letak beradaptasi dengan rapi tanpa error `RenderFlex overflowed`. | Lulus | `log-pengujian-final.md` (Uji Chrome) |
| `TC-07` | Membangun dan memasang paket rilis APK pada perangkat Android fisik (`flutter build apk --release`). | Paket APK terpasang dan seluruh alur utama berjalan pada perangkat keras Android fisik. | Perangkat fisik Android dan Android SDK belum tersedia pada lingkungan pengujian saat ini. | Belum diuji | `log-pengujian-final.md` (Bagian Batasan) |

---

## 5. Pembahasan
Pada `TC-01` sampai `TC-06`, hasil aktual **seluruh skenario alur utama, validasi, penanganan error, dan responsivitas layar telah sesuai** dengan hasil yang diharapkan karena **seluruh komponen antarmuka terhubung ke satu model data `PeminjamanBuku` dan satu repository terpusat (`CeriaReadsRepository`) serta lulus pemeriksaan statis `flutter analyze` tanpa error**. Tindak lanjutnya pada versi final `1.0.0` ini adalah **menambahkan kasus uji otomatis `TC-03` (verifikasi persetujuan petugas) ke dalam berkas `test/final_release_test.dart`** untuk menindaklanjuti daftar prioritas dari Tugas 15.

Sementara itu, pada `TC-07`, hasil aktual **pengujian langsung pada perangkat Android fisik masih berstatus belum diuji** karena **lingkungan pengembangan saat ini difokuskan pada target Flutter Web (Google Chrome) dan belum terpasang Android SDK/perangkat uji fisik**. Tindak lanjutnya adalah **menyiapkan emulator/perangkat Android serta menghubungkan `CeriaReadsRepository` ke database backend produksi pada tahap pengembangan pascaperkuliahan**.

---

## 6. Kesimpulan
* **Ketercapaian CPMK-5:** Mahasiswa telah mampu menghasilkan, mendemonstrasikan melalui bukti terukur, dan mempertanggungjawabkan solusi aplikasi bergerak **CeriaReads (`v1.0.0`)** untuk kebutuhan layanan peminjaman buku Sistem Informasi. Hal ini dibuktikan melalui kode sumber final pada `UAS-16/final-app/`, hasil analisis statis bersih (`No issues found!`), kelulusan seluruh pengujian otomatis (`All tests passed!`), dokumentasi teknis yang lengkap, serta pemetaan kebutuhan ke implementasi yang konsisten.
* **Batasan:** Penyimpanan data pada versi `1.0.0` masih bersifat sementara di memori (*in-memory*), pemilihan foto lampiran masih menggunakan penanda simulasi, dan pengujian langsung pada perangkat keras Android fisik (`TC-07`) belum dijalankan.
* **Refleksi dan Kontribusi Individu:** Kontribusi saya mencakup perancangan kebutuhan sistem, pemodelan data `PeminjamanBuku`, pengembangan antarmuka responsif Material 3, integrasi alur pengajuan dan verifikasi petugas, penyusunan pengujian otomatis, serta penulisan dokumentasi teknis dan laporan akhir. Dari hasil pengujian, saya mengetahui bahwa penyatuan sumber data (*single source of truth*) dan penerapan `LayoutBuilder` sangat menentukan konsistensi data serta kestabilan tampilan pada berbagai ukuran layar. Pengembangan berikutnya yang perlu diprioritaskan adalah mengintegrasikan REST API dan database persisten serta menguji build APK pada perangkat Android fisik karena kedua hal tersebut dibutuhkan agar aplikasi dapat digunakan secara operasional oleh petugas Panti Baca Ceria dalam jangka panjang.