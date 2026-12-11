import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/models.dart';

/// Kartu informasi satu buku (sampul, detail, status stok, dan tarif denda).
class BukuCard extends StatelessWidget {
  final Buku buku;

  const BukuCard({super.key, required this.buku});

  // Format angka ribuan sederhana dengan titik (misal 1000 -> 1.000).
  String _formatRupiah(int nominal) {
    final teks = nominal.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < teks.length; i++) {
      final sisaDariKanan = teks.length - i;
      if (i > 0 && sisaDariKanan % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(teks[i]);
    }
    return 'Rp$buffer';
  }

  @override
  Widget build(BuildContext context) {
    final bool adaStok = buku.tersedia;
    final Color warnaStatus =
        adaStok ? const Color(0xFF1D8348) : const Color(0xFFD93025);
    final Color latarStatus =
        adaStok ? const Color(0xFFEAF7EE) : const Color(0xFFFDECEC);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                buku.sampulAsset,
                width: 72,
                height: 96,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x140071E3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      buku.kategori,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0071E3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    buku.judul,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1D1D1F),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    buku.pengarang,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6E6E73),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: latarStatus,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              adaStok
                                  ? CupertinoIcons.checkmark_circle_fill
                                  : CupertinoIcons.xmark_circle_fill,
                              size: 14,
                              color: warnaStatus,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                adaStok ? 'Tersedia (${buku.stok})' : 'Habis',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: warnaStatus,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'Denda ${_formatRupiah(buku.hitungDenda())}/hari',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6E6E73),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
