import 'package:flutter/foundation.dart';

import '../../data/models.dart';

enum AnswerState { idle, correct, wrong, dimmed }

/// Логика квиза без UI: текущий вопрос, выбранный ответ, счёт.
class QuizController extends ChangeNotifier {
  QuizController(this.questions)
      : assert(questions.isNotEmpty, 'В квизе должен быть хотя бы один вопрос');

  final List<QuizQuestion> questions;

  int _index = 0;
  int? _picked;
  int _score = 0;
  bool _done = false;

  int get index => _index;
  int get total => questions.length;
  int get score => _score;
  int? get picked => _picked;
  bool get isDone => _done;
  bool get isAnswered => _picked != null;
  bool get isLast => _index == questions.length - 1;
  bool get isCorrect => _picked == current.answerIndex;
  QuizQuestion get current => questions[_index];

  AnswerState stateOf(int option) {
    final picked = _picked;
    if (picked == null) return AnswerState.idle;
    if (option == current.answerIndex) return AnswerState.correct;
    if (option == picked) return AnswerState.wrong;
    return AnswerState.dimmed;
  }

  /// Выбор ответа. Повторный выбор в том же вопросе игнорируется.
  void pick(int option) {
    if (_done || _picked != null) return;
    RangeError.checkValidIndex(option, current.options, 'option');
    _picked = option;
    if (option == current.answerIndex) _score++;
    notifyListeners();
  }

  /// Следующий вопрос или завершение, если вопрос был последним.
  void next() {
    if (_done || _picked == null) return;
    if (isLast) {
      _done = true;
    } else {
      _index++;
      _picked = null;
    }
    notifyListeners();
  }

  void restart() {
    _index = 0;
    _picked = null;
    _score = 0;
    _done = false;
    notifyListeners();
  }
}

/// Подпись к результату в зависимости от доли верных ответов.
String scoreNote(int score, int total) {
  if (total == 0) return '';
  final ratio = score / total;
  if (ratio == 1) return 'Идеально. Ты знаешь эту страну как местный.';
  if (ratio >= 0.8) return 'Почти идеально. Одна ошибка — не в счёт.';
  if (ratio >= 0.6) return 'Хороший результат. Ещё немного до идеала.';
  if (ratio >= 0.4) return 'Неплохо. Загляни в карточки и пройди ещё раз.';
  return 'Начни с карточек страны — и попробуй снова.';
}
