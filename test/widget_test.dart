import 'package:atlas/app/atlas_app.dart';
import 'package:atlas/data/demo_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Подгружает шрифты приложения, чтобы раскладка в тестах была как на устройстве.
Future<void> _loadAppFonts() async {
  const fonts = {
    'Unbounded': 'assets/fonts/Unbounded-Variable.ttf',
    'Onest': 'assets/fonts/Onest-Variable.ttf',
    'JetBrainsMono': 'assets/fonts/JetBrainsMono-Variable.ttf',
  };
  for (final entry in fonts.entries) {
    final loader = FontLoader(entry.key)..addFont(rootBundle.load(entry.value));
    await loader.load();
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadAppFonts();
  });

  testWidgets('explore → country → quiz → result', (tester) async {
    tester.view.physicalSize = const Size(390, 844) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(AtlasApp(progress: demoProgress()));
    expect(find.text('Куда сегодня?'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(RegExp('Страна недели: Япония')));
    await tester.pumpAndSettle();
    expect(find.text('Иена, ¥'), findsOneWidget);

    await tester.tap(find.text('Начать'));
    await tester.pumpAndSettle();

    for (var i = 0; i < 5; i++) {
      await tester.tap(find.bySemanticsLabel(RegExp(r'^A\. ')));
      await tester.pump();
      await tester.tap(find.byType(FilledButton).last);
      await tester.pumpAndSettle();
    }
    expect(find.text('Штамп добавлен в паспорт'), findsOneWidget);

    await tester.tap(find.text('В паспорт'));
    await tester.pumpAndSettle();
    expect(find.text('Штампы'), findsOneWidget);
  });
}
