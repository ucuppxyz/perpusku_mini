/// Abstract class sebagai cetak biru dasar untuk seluruh jenis buku.
abstract class Buku {
  final String kode;
  final String judul;
  final String pengarang;
  final String kategori;
  final String sampulAsset;

  // Field private agar stok hanya dapat dibaca melalui getter.
  final int _stok;
  final int dipinjam;

  Buku({
    required this.kode,
    required this.judul,
    required this.pengarang,
    required this.kategori,
    required this.sampulAsset,
    required int stok,
    this.dipinjam = 0,
  }) : _stok = stok < 0 ? 0 : stok;

  /// Jumlah stok buku yang tersedia saat ini.
  int get stok => _stok;

  /// Bernilai true apabila masih ada stok yang bisa dipinjam.
  bool get tersedia => _stok > 0;

  /// Menghitung tarif denda keterlambatan per hari (dalam Rupiah).
  int hitungDenda();
}
