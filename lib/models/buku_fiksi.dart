import 'buku.dart';

/// Turunan [Buku] untuk kategori Fiksi dengan tarif denda Rp1.000/hari.
class BukuFiksi extends Buku {
  BukuFiksi({
    required super.kode,
    required super.judul,
    required super.pengarang,
    required super.sampulAsset,
    required super.stok,
    super.dipinjam = 0,
  }) : super(kategori: 'Fiksi');

  @override
  int hitungDenda() => 1000;
}
