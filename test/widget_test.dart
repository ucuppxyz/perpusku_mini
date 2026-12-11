import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:perpusku_mni/main.dart';

void main() {
  testWidgets('Menampilkan beranda PerpusKu, statistik, dan filter kategori', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PerpusKuApp());
    await tester.pumpAndSettle();

    // Header dan info perpustakaan tampil
    expect(find.text('PerpusKu'), findsOneWidget);
    expect(find.text('Baca, pinjam, dan bertumbuh.'), findsOneWidget);
    expect(find.text('08.00–16.00'), findsOneWidget);
    expect(find.text('Gedung A, Lantai 2'), findsOneWidget);

    // Angka statistik dihitung dari data contoh (Total=27, Tersedia=14, Dipinjam=13)
    expect(find.text('27'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('13'), findsOneWidget);

    // Semua buku tampil di awal
    expect(find.text('Senja di Pelabuhan'), findsOneWidget);
    expect(find.text('Dasar Pemrograman Dart'), findsOneWidget);

    // Filter Fiksi
    final filterFiksi = find.text('Fiksi').first;
    await tester.ensureVisible(filterFiksi);
    await tester.tap(filterFiksi);
    await tester.pumpAndSettle();
    expect(find.text('Senja di Pelabuhan'), findsOneWidget);
    expect(find.text('Dasar Pemrograman Dart'), findsNothing);

    // Filter Pelajaran
    final filterPelajaran = find.text('Pelajaran').first;
    await tester.ensureVisible(filterPelajaran);
    await tester.tap(filterPelajaran);
    await tester.pumpAndSettle();
    expect(find.text('Senja di Pelabuhan'), findsNothing);
    expect(find.text('Dasar Pemrograman Dart'), findsOneWidget);
  });

  testWidgets('Bebas overflow di layar HP kecil maupun desktop', (
    WidgetTester tester,
  ) async {
    // Layar HP kecil (320x640)
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PerpusKuApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Layar desktop (1280x800)
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpWidget(const PerpusKuApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
