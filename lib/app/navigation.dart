import 'package:flutter/material.dart';

import '../features/place/place_screen.dart';
import '../features/quiz/quiz_screen.dart';
import 'scopes.dart';

void openPlace(BuildContext context, String placeId) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => PlaceScreen(placeId: placeId)),
  );
}

void openQuiz(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => const QuizScreen()),
  );
}

/// Закрывает экраны поверх вкладок и открывает нужную вкладку.
void goToTab(BuildContext context, int tab) {
  final nav = NavScope.read(context);
  Navigator.of(context).popUntil((route) => route.isFirst);
  nav.selectTab(tab);
}

/// Закрывает экраны поверх вкладок и показывает место на карте.
void showPlaceOnMap(BuildContext context, String placeId) {
  final nav = NavScope.read(context);
  Navigator.of(context).popUntil((route) => route.isFirst);
  nav.showOnMap(placeId);
}
