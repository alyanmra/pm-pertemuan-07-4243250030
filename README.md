# Tugas Rutin 7: Planner Tugas Kuliah dengan State Management

Pemrograman Mobile, Pertemuan 7

## Identitas

- Nama : Alya Namira
- NIM : 4243250030
- Kelas : PSIK24D

## Deskripsi Aplikasi

Aplikasi pencatat tugas kuliah dengan tiga halaman yang berbagi state: daftar tugas, form tambah tugas, dan statistik. Tugas dapat ditambah, ditandai selesai, dan dihapus. Navigasi memakai `go_router`, dan state bersama dikelola dengan Provider (`ChangeNotifier`).

## Tangkapan Layar

| Daftar Tugas | Tambah Tugas | Statistik |
|---|---|---|
| ![Daftar](screenshots/daftar.png) | ![Form](screenshots/form.png) | ![Statistik](screenshots/statistik.png) |

## Letak Setiap State

```mermaid
flowchart TD
    P["ChangeNotifierProvider: DaftarTugasModel (state bersama)"]
    P --> D["Halaman Daftar: watch dan read"]
    P --> F["Halaman Form: read"]
    P --> S["Halaman Statistik: watch"]
    P --> N["Navigasi: select jumlahAktif untuk badge"]
    D --> L1["setState: filter Semua, Aktif, Selesai (lokal)"]
    F --> L2["setState: tenggat terpilih (lokal)"]
    F --> L3["initState dan dispose: TextEditingController (lokal)"]
```

| State | Letak | Alasan |
|---|---|---|
| Daftar tugas | Bersama (`DaftarTugasModel`) | Dibutuhkan halaman daftar, form, statistik, dan badge navigasi |
| Filter Semua/Aktif/Selesai | Lokal (`setState`) | Hanya dipakai halaman daftar |
| Tenggat yang dipilih di form | Lokal (`setState`) | Hanya relevan selama form terbuka |
| `TextEditingController` | Lokal (`initState`, `dispose`) | Hanya dipakai form dan harus dibersihkan |

## Penjelasan: Lifecycle dan Pemilihan Provider

Aplikasi ini memakai dua jenis state. Filter Semua/Aktif/Selesai pada halaman daftar adalah ephemeral state karena hanya dipakai satu halaman, sehingga saya mengelolanya dengan `setState` di `_HalamanDaftarState`. Daftar tugas adalah app state karena dibutuhkan halaman daftar, form, statistik, dan badge di navigasi, sehingga disimpan di `DaftarTugasModel` (`ChangeNotifier`) yang disediakan oleh `ChangeNotifierProvider` di atas `MaterialApp.router`. Pemisahan ini mengikuti prinsip menyimpan state sedekat mungkin dengan pemakainya.

Pada halaman form, dua `TextEditingController` dibuat di `initState` karena cukup dibuat sekali ketika `State` dibuat, lalu dibuang di `dispose` agar tidak terjadi kebocoran memori. Setelah `await showDatePicker`, saya memeriksa `if (!mounted) return;` sebelum memanggil `setState`, karena halaman bisa saja sudah ditutup.

Saya memilih Provider karena kebutuhan state aplikasi ini masih tergolong kecil sampai sedang dan Provider hanya butuh sedikit kode. Halaman statistik memakai `context.watch` agar ikut berubah, tombol memakai `context.read` di callback, dan badge navigasi memakai `context.select` sehingga hanya dibangun ulang saat jumlah tugas aktif berubah. Dibandingkan Cubit, Provider lebih sedikit berkas dan lebih cepat saya pahami, sedangkan manfaat state immutable dari Cubit belum terlalu dibutuhkan di aplikasi sekecil ini. Model tidak mengimpor pustaka UI, jadi logikanya mudah diuji dengan unit test tanpa menjalankan widget.

## Pernyataan Penggunaan AI

Saya menggunakan AI untuk membantu memahami konsep `setState`, lifecycle `StatefulWidget`, Provider, dan `go_router`. Beserta merapikan isi README.