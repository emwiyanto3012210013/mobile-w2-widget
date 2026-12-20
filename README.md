# Tugas Latihan 1 Pertemuan 2 (Desain Widget)

Repository ini berisi hasil pengerjaan **Tugas Latihan 1 Pertemuan 2 (Desain Widget)** mata kuliah **Pemrograman Mobile** (Departemen Informatika, UISI).

- **Nama**: Em Sandi Satu Wiyanto
- **NIM**: 3012210013
- **Email**: em.wiyanto22@student.uisi.ac.id
- **GitHub**: [@emwiyanto3012210013](https://github.com/emwiyanto3012210013)

## Daftar File

| Bagian | File | Deskripsi |
| --- | --- | --- |
| File 1 · Stateless | [`lib/file1_stateless.dart`](./lib/file1_stateless.dart) | Halaman profil (`CircleAvatar`, nama, satu baris ikon kontak dengan `Row` & `Container`) serta widget `KartuMahasiswa` (`nama`, `nim`, `prodi`) yang menampilkan 3 kartu dalam `Column`. |
| File 2 · Stateful | [`lib/file2_stateful.dart`](./lib/file2_stateful.dart) | Counter interaktif dengan tombol **Tambah**, **Kurang**, dan **Reset** menggunakan `setState()`. |
| Entry Point Gabungan | [`lib/main.dart`](./lib/main.dart) | Navigasi tab untuk mencoba **File 1 · Stateless** dan **File 2 · Stateful** dalam satu aplikasi. |
| Pengujian | [`test/widget_test.dart`](./test/widget_test.dart) | Widget test untuk memverifikasi komponen `KartuMahasiswa`, halaman profil, dan fungsi counter `setState()`. |

## Cara Menjalankan

Menjalankan aplikasi gabungan (dengan navigasi ke kedua halaman):
```bash
flutter pub get
flutter run
```

Atau menjalankan masing-masing file secara terpisah:
```bash
flutter run -t lib/file1_stateless.dart
flutter run -t lib/file2_stateful.dart
```

Menjalankan widget test:
```bash
flutter test
```

## Screenshot Tampilan

### File 1 · Stateless (Profil & 3 `KartuMahasiswa`)
![File 1 - Stateless](./screenshots/file1_stateless.png)

### File 2 · Stateful (Counter Tambah, Kurang, Reset)
![File 2 - Stateful](./screenshots/file2_stateful.png)
