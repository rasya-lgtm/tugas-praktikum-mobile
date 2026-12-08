import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pertemuan8/main.dart';
import 'package:pertemuan8/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget buildHomePage({Key? key}) {
  return ChangeNotifierProvider(
    create: (_) => ThemeProvider(),
    child: MaterialApp(home: HomePage(key: key)),
  );
}

void main() {
  testWidgets('loads the saved username', (tester) async {
    SharedPreferences.setMockInitialValues({'user_name': 'Rifa'});

    await tester.pumpWidget(buildHomePage());
    await tester.pumpAndSettle();

    expect(find.text('Nama: Rifa'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'Rifa',
    );
  });

  testWidgets('saves the username and restores it after reload', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(buildHomePage());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '  Rifa  ');
    await tester.tap(find.text('Simpan nama'));
    await tester.pumpAndSettle();

    expect(find.text('Nama: Rifa'), findsOneWidget);

    await tester.pumpWidget(buildHomePage(key: const ValueKey('reloaded')));
    await tester.pumpAndSettle();

    expect(find.text('Nama: Rifa'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'Rifa',
    );
  });
}
