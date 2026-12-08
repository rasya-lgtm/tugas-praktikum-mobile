import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas3_bmi/main.dart';

void main() {
  testWidgets('BMI perempuan dapat dihitung lalu direset', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Perempuan'));
    await tester.enterText(find.widgetWithText(TextField, 'Tinggi badan'), '165');
    await tester.enterText(find.widgetWithText(TextField, 'Berat badan'), '62');
    await tester.tap(find.text('Hitung BMI'));
    await tester.pumpAndSettle();

    expect(find.text('Hasil BMI Perempuan'), findsOneWidget);
    expect(find.text('22.8'), findsOneWidget);
    expect(find.text('Berat badan ideal'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(find.text('Hasil BMI Perempuan'), findsNothing);
    expect(find.text('22.8'), findsNothing);
    expect(find.text('Pilih jenis kelamin terlebih dahulu.'), findsNothing);
    expect(find.text('165'), findsNothing);
    expect(find.text('62'), findsNothing);
  });

  testWidgets('hasil BMI menampilkan jenis kelamin laki-laki', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Laki-laki'));
    await tester.enterText(find.widgetWithText(TextField, 'Tinggi badan'), '180');
    await tester.enterText(find.widgetWithText(TextField, 'Berat badan'), '90');
    await tester.tap(find.text('Hitung BMI'));
    await tester.pumpAndSettle();

    expect(find.text('Hasil BMI Laki-laki'), findsOneWidget);
    expect(find.text('Berat badan berlebih'), findsOneWidget);
  });
}
