// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:tugas6_detail_grid/main.dart';

void main() {
  testWidgets('selecting a destination opens its details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Raja Ampat').first);
    await tester.pumpAndSettle();

    expect(find.text('Raja Ampat'), findsOneWidget);
    expect(find.text('Papua'), findsOneWidget);
  });
}
