import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latihan1_pertemuan2_widget/file1_stateless.dart';
import 'package:latihan1_pertemuan2_widget/file2_stateful.dart';

void main() {
  testWidgets('File 1 menampilkan profil dan 3 KartuMahasiswa', (tester) async {
    await tester.pumpWidget(const StatelessApp());

    expect(find.byType(CircleAvatar), findsWidgets);
    expect(find.byType(KartuMahasiswa), findsNWidgets(3));
    expect(find.text('Em Sandi Satu Wiyanto'), findsNWidgets(2));
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('Siti Rahmawati'), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.location_on), findsOneWidget);
  });

  testWidgets('File 2 counter tambah, kurang, dan reset memakai setState',
      (tester) async {
    await tester.pumpWidget(const StatefulCounterApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Tambah'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Tambah'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.text('Kurang'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}
