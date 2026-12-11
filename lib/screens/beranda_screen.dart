import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/buku_card.dart';
import '../widgets/statistik_box.dart';

/// Pilihan kategori untuk filter daftar buku.
enum FilterKategori { semua, fiksi, pelajaran }

/// Halaman utama PerpusKu yang menampilkan ringkasan dan daftar buku.
class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  FilterKategori _filterAktif = FilterKategori.semua;

  // Data contoh buku (fiktif) beserta jumlah eksemplar yang sedang dipinjam.
  final List<Buku> _daftarBuku = [
    BukuFiksi(
      kode: 'F001',
      judul: 'Senja di Pelabuhan',
      pengarang: 'Rani Maheswari',
      sampulAsset: 'assets/images/sampul_f001.png',
      stok: 3,
      dipinjam: 2,
    ),
    BukuFiksi(
      kode: 'F002',
      judul: 'Rumah di Atas Awan',
      pengarang: 'Bagas Pradana',
      sampulAsset: 'assets/images/sampul_f002.png',
      stok: 0,
      dipinjam: 3,
    ),
    BukuFiksi(
      kode: 'F003',
      judul: 'Surat dari Hutan',
      pengarang: 'Nadia Kirana',
      sampulAsset: 'assets/images/sampul_f003.png',
      stok: 2,
      dipinjam: 1,
    ),
    BukuPelajaran(
      kode: 'P001',
      judul: 'Dasar Pemrograman Dart',
      pengarang: 'Arif Nugroho',
      sampulAsset: 'assets/images/sampul_p001.png',
      stok: 5,
      dipinjam: 2,
    ),
    BukuPelajaran(
      kode: 'P002',
      judul: 'Matematika Terapan',
      pengarang: 'Sinta Lestari',
      sampulAsset: 'assets/images/sampul_p002.png',
      stok: 4,
      dipinjam: 1,
    ),
    BukuPelajaran(
      kode: 'P003',
      judul: 'Basis Data Praktis',
      pengarang: 'Dimas Saputra',
      sampulAsset: 'assets/images/sampul_p003.png',
      stok: 0,
      dipinjam: 4,
    ),
  ];

  // Statistik dihitung langsung dari daftar buku.
  int get _jumlahTersedia =>
      _daftarBuku.fold(0, (jumlah, buku) => jumlah + buku.stok);

  int get _jumlahDipinjam =>
      _daftarBuku.fold(0, (jumlah, buku) => jumlah + buku.dipinjam);

  int get _totalBuku => _jumlahTersedia + _jumlahDipinjam;

  List<Buku> get _bukuTersaring {
    switch (_filterAktif) {
      case FilterKategori.fiksi:
        return _daftarBuku.whereType<BukuFiksi>().toList();
      case FilterKategori.pelajaran:
        return _daftarBuku.whereType<BukuPelajaran>().toList();
      case FilterKategori.semua:
        return _daftarBuku;
    }
  }

  @override
  Widget build(BuildContext context) {
    final daftarTampil = _bukuTersaring;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header
                  const Text(
                    'PerpusKu',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1D1D1F),
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Baca, pinjam, dan bertumbuh.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6E6E73),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 2. Banner ilustrasi perpustakaan
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D000000),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.asset(
                          'assets/images/banner_perpus.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. Info jam buka dan lokasi
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A000000),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Wrap(
                      spacing: 24,
                      runSpacing: 8,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.clock_fill,
                              size: 18,
                              color: Color(0xFF0071E3),
                            ),
                            SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                '08.00–16.00',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1D1D1F),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.location_solid,
                              size: 18,
                              color: Color(0xFF0071E3),
                            ),
                            SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'Gedung A, Lantai 2',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1D1D1F),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4. Tiga kotak statistik (Row + Expanded)
                  Row(
                    children: [
                      Expanded(
                        child: StatistikBox(
                          label: 'Total Buku',
                          nilai: _totalBuku,
                          ikon: CupertinoIcons.book_fill,
                          warnaAksen: const Color(0xFF0071E3),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: StatistikBox(
                          label: 'Tersedia',
                          nilai: _jumlahTersedia,
                          ikon: CupertinoIcons.checkmark_seal_fill,
                          warnaAksen: const Color(0xFF1D8348),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: StatistikBox(
                          label: 'Dipinjam',
                          nilai: _jumlahDipinjam,
                          ikon: CupertinoIcons.arrow_up_right_circle_fill,
                          warnaAksen: const Color(0xFFE67E22),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 5. Filter kategori
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl<FilterKategori>(
                      groupValue: _filterAktif,
                      backgroundColor: const Color(0xFFE5E5EA),
                      thumbColor: Colors.white,
                      children: const {
                        FilterKategori.semua: Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Semua',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1D1D1F),
                            ),
                          ),
                        ),
                        FilterKategori.fiksi: Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Fiksi',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1D1D1F),
                            ),
                          ),
                        ),
                        FilterKategori.pelajaran: Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Pelajaran',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1D1D1F),
                            ),
                          ),
                        ),
                      },
                      onValueChanged: (nilai) {
                        if (nilai != null) {
                          setState(() => _filterAktif = nilai);
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 6. Daftar buku
                  for (final buku in daftarTampil) BukuCard(buku: buku),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
