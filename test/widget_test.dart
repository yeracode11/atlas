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

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  // Тайлы выключены: тесты не ходят в сеть.
  await tester.pumpWidget(
    AtlasApp(progress: demoProgress(), enableMapTiles: false),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadAppFonts();
  });

  testWidgets('place card: mark as visited adds a stamp', (tester) async {
    await _pumpApp(tester);
    expect(find.text('Алматы'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(RegExp('Место дня: Медеу')));
    await tester.pumpAndSettle();
    expect(find.text('10 500 м²'), findsOneWidget);

    // Медеу в демо уже посещён: снимаем и ставим отметку снова.
    final visitedButton = find.textContaining('Вы здесь были');
    await tester.scrollUntilVisible(visitedButton, 300);
    await tester.tap(visitedButton);
    await tester.pumpAndSettle();
    expect(find.text('Я здесь был'), findsOneWidget);

    // Убираем снекбар, чтобы он не перекрывал кнопку.
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Я здесь был'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Вы здесь были'), findsOneWidget);
  });

  testWidgets('map tab shows a card for the tapped place', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Карта'));
    await tester.pumpAndSettle();
    expect(find.textContaining('на карте'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(RegExp('^Кок-Тобе')));
    await tester.pumpAndSettle();
    expect(find.text('Подробнее'), findsOneWidget);
  });

  testWidgets('quiz runs to the result', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Квиз'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Пройти ещё раз'));
    await tester.pumpAndSettle();

    for (var i = 0; i < 8; i++) {
      await tester.tap(find.bySemanticsLabel(RegExp(r'^A\. ')));
      await tester.pump();
      await tester.tap(find.byType(FilledButton).last);
      await tester.pumpAndSettle();
    }
    expect(find.text('КВИЗ ПРОЙДЕН · АЛМАТЫ'), findsOneWidget);
  });
}
