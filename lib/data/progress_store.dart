import 'package:flutter/foundation.dart';

/// Прогресс пользователя: посещённые места (штампы), лучший результат квиза
/// и серия дней.
///
/// В MVP хранится в памяти. Для сохранения между запусками достаточно
/// подменить реализацию (shared_preferences / drift), не трогая экраны.
class ProgressStore extends ChangeNotifier {
  ProgressStore({
    Map<String, DateTime>? visits,
    int? bestQuizScore,
    this.streakDays = 0,
  })  : _visits = {...?visits},
        _bestQuizScore = bestQuizScore;

  final Map<String, DateTime> _visits;
  int? _bestQuizScore;
  final int streakDays;

  int get visitedCount => _visits.length;
  bool isVisited(String placeId) => _visits.containsKey(placeId);
  DateTime? visitedAt(String placeId) => _visits[placeId];

  int? get bestQuizScore => _bestQuizScore;

  /// Отмечает место посещённым или снимает отметку.
  void toggleVisit(String placeId, {required DateTime at}) {
    if (_visits.remove(placeId) == null) {
      _visits[placeId] = at;
    }
    notifyListeners();
  }

  /// Сохраняет результат квиза, если он лучше прежнего.
  void recordQuiz(int score) {
    final best = _bestQuizScore;
    if (best == null || score > best) {
      _bestQuizScore = score;
      notifyListeners();
    }
  }
}
