# PerpusKu Mini

Aplikasi Flutter satu halaman untuk menampilkan katalog buku perpustakaan mini dengan tema bersih bergaya Apple, filter kategori interaktif, dan perhitungan statistik otomatis dari model OOP.

## Struktur Proyek

```text
lib/
├── main.dart
├── models/
│   ├── buku.dart            # Abstract class Buku (_stok private + getter, hitungDenda)
│   ├── buku_fiksi.dart      # Subclass Buku untuk kategori Fiksi (denda Rp1.000/hari)
│   ├── buku_pelajaran.dart  # Subclass Buku untuk kategori Pelajaran (denda Rp2.000/hari)
│   └── models.dart          # Barrel file ekspor seluruh model
├── screens/
│   └── beranda_screen.dart  # Halaman utama (StatefulWidget + filter kategori)
└── widgets/
    ├── buku_card.dart       # Kartu tampilan satu buku
    └── statistik_box.dart   # Kotak ringkasan statistik
```

## Cara Menjalankan

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
