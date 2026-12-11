import 'buku.dart';

/// Turunan [Buku] untuk kategori Pelajaran dengan tarif denda Rp2.000/hari.
class BukuPelajaran extends Buku {
  BukuPelajaran({
    required super.kode,
    required super.judul,
    required super.pengarang,
    required super.sampulAsset,
    required super.stok,
    super.dipinjam = 0,
  }) : super(kategori: 'Pelajaran');

  @override
  int hitungDenda() => 2000;
}
