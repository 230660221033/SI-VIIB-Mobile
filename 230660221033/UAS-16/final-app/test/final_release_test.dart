import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ceriareads_final_app/main.dart';

void main() {
  testWidgets(
      'Alur final UAS: daftar tampil, tambah pengajuan, verifikasi setujui, dan filter status',
      (tester) async {
    await tester.pumpWidget(const CeriaReadsFinalApp());
    await tester.pumpAndSettle();

    // 1. Data awal tampil (TC-01)
    expect(find.text('Filosofi Teras — Henry Manampiring'), findsOneWidget);
    expect(find.text('Laut Bercerita — Leila S. Chudori'), findsOneWidget);

    // 2. Tambah pengajuan baru (TC-02)
    await tester.tap(find.byKey(const Key('fab_tambah')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('form_nama')), 'Siti Aminah');
    await tester.enterText(
        find.byKey(const Key('form_email')), 'siti@ceriareads.org');
    await tester.enterText(
        find.byKey(const Key('form_judul')), 'Bumi Manusia');
    await tester.enterText(find.byKey(const Key('form_durasi')), '10');

    await tester.tap(find.byKey(const Key('btn_simpan_form')));
    await tester.pumpAndSettle();

    expect(find.text('Bumi Manusia'), findsOneWidget);

    // 3. Verifikasi persetujuan transaksi oleh petugas (TC-03)
    await tester.tap(find.text('Laut Bercerita — Leila S. Chudori'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('btn_setujui_detail')));
    await tester.pumpAndSettle();

    // 4. Filter status 'Menunggu' hanya menyisakan 'Bumi Manusia' (TC-01)
    await tester.tap(find.widgetWithText(FilterChip, 'Menunggu'));
    await tester.pumpAndSettle();

    expect(find.text('Bumi Manusia'), findsOneWidget);
    expect(find.text('Laut Bercerita — Leila S. Chudori'), findsNothing);
  });
}