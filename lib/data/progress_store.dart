import 'package:flutter/foundation.dart';

import 'models.dart';

@immutable
class Stamp {
  const Stamp({required this.date, required this.score, required this.total});

  final DateTime date;
  final int score;
  final int total;
}

/// Прогресс пользователя: открытые карточки, штампы за квизы и серия дней.
///
/// В MVP хранится в памяти. Для сохранения между запусками достаточно
/// подменить реализацию (shared_preferences / drift), не трогая экраны.
class ProgressStore extends ChangeNotifier {
  ProgressStore({
    Map<String, Stamp>? stamps,
    Set<String>? openedCards,
    this.streakDays = 0,
  })  : _stamps = {...?stamps},
        _opened = {...?openedCards};

  final Map<String, Stamp> _stamps;
  final Set<String> _opened;
  final int streakDays;

  int get stampCount => _stamps.length;
  int get openedCount => _opened.length;

  Stamp? stampFor(String code) => _stamps[code];
  bool hasStamp(String code) => _stamps.containsKey(code);

  bool isOpened(String cardKey) => _opened.contains(cardKey);

  int openedFor(Country country) =>
      country.cardKeys.where(_opened.contains).length;

  int openedOfKind(Country country, CardKind kind) {
    final length = switch (kind) {
      CardKind.place => country.places.length,
      CardKind.dish => country.dishes.length,
      CardKind.phrase => country.phrases.length,
    };
    var count = 0;
    for (var i = 0; i < length; i++) {
      if (_opened.contains(country.cardKey(kind, i))) count++;
    }
    return count;
  }

  double progressFor(Country country) => country.cardCount == 0
      ? 0
      : openedFor(country) / country.cardCount;

  void openCard(String cardKey) {
    if (_opened.add(cardKey)) notifyListeners();
  }

  /// Сохраняет результат квиза. Штамп остаётся с лучшим результатом.
  void recordQuiz(
    String code, {
    required int score,
    required int total,
    required DateTime at,
  }) {
    final previous = _stamps[code];
    if (previous == null || score >= previous.score) {
      _stamps[code] = Stamp(date: at, score: score, total: total);
    }
    notifyListeners();
  }
}
