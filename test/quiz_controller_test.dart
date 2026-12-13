import 'package:atlas/data/almaty_quiz.dart';
import 'package:atlas/data/places.dart';
import 'package:atlas/data/progress_store.dart';
import 'package:atlas/features/quiz/quiz_controller.dart';
import 'package:atlas/shared/ru_plural.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('QuizController', () {
    late QuizController quiz;

    setUp(() => quiz = QuizController(almatyQuiz));
    tearDown(() => quiz.dispose());

    test('counts only correct answers and finishes after the last question',
        () {
      for (var i = 0; i < quiz.total; i++) {
        final q = quiz.current;
        final wrong = (q.answerIndex + 1) % q.options.length;
        quiz.pick(i.isEven ? q.answerIndex : wrong);
        quiz.next();
      }
      expect(quiz.isDone, isTrue);
      expect(quiz.score, (quiz.total + 1) ~/ 2);
    });

    test('ignores a second pick and next() before answering', () {
      quiz.next();
      expect(quiz.index, 0);

      final q = quiz.current;
      quiz.pick(q.answerIndex);
      quiz.pick((q.answerIndex + 1) % q.options.length);
      expect(quiz.picked, q.answerIndex);
      expect(quiz.score, 1);
    });

    test('marks states after an answer', () {
      final q = quiz.current;
      final wrong = (q.answerIndex + 1) % q.options.length;
      quiz.pick(wrong);
      expect(quiz.stateOf(q.answerIndex), AnswerState.correct);
      expect(quiz.stateOf(wrong), AnswerState.wrong);
      expect(quiz.isCorrect, isFalse);
    });

    test('restart resets everything', () {
      quiz.pick(quiz.current.answerIndex);
      quiz.next();
      quiz.restart();
      expect(quiz.index, 0);
      expect(quiz.score, 0);
      expect(quiz.isAnswered, isFalse);
      expect(quiz.isDone, isFalse);
    });
  });

  group('content', () {
    test('quiz questions are well-formed', () {
      for (final q in almatyQuiz) {
        expect(q.answerIndex, inInclusiveRange(0, q.options.length - 1),
            reason: q.question);
        expect(q.options.toSet().length, q.options.length, reason: q.question);
      }
    });

    test('places have unique ids, codes and numbers inside Almaty area', () {
      expect(places.map((p) => p.id).toSet().length, places.length);
      expect(places.map((p) => p.code).toSet().length, places.length);
      expect(places.map((p) => p.number).toSet().length, places.length);
      expect(places.where((p) => p.featured), hasLength(1));
      for (final place in places) {
        expect(place.latitude, inInclusiveRange(42.9, 43.4), reason: place.id);
        expect(place.longitude, inInclusiveRange(76.7, 77.2), reason: place.id);
        expect(place.facts, isNotEmpty, reason: place.id);
        expect(place.spots, isNotEmpty, reason: place.id);
      }
    });
  });

  group('ProgressStore', () {
    test('keeps the best quiz score', () {
      final store = ProgressStore();
      store.recordQuiz(6);
      store.recordQuiz(3);
      expect(store.bestQuizScore, 6);
    });

    test('toggles a visit on and off', () {
      final store = ProgressStore();
      final at = DateTime(2026, 12, 14);
      store.toggleVisit('koktobe', at: at);
      expect(store.isVisited('koktobe'), isTrue);
      expect(store.visitedAt('koktobe'), at);
      store.toggleVisit('koktobe', at: at);
      expect(store.isVisited('koktobe'), isFalse);
      expect(store.visitedCount, 0);
    });
  });

  test('pluralRu', () {
    expect(pluralRu(1, 'место', 'места', 'мест'), 'место');
    expect(pluralRu(3, 'место', 'места', 'мест'), 'места');
    expect(pluralRu(9, 'место', 'места', 'мест'), 'мест');
    expect(pluralRu(11, 'место', 'места', 'мест'), 'мест');
    expect(pluralRu(21, 'место', 'места', 'мест'), 'место');
    expect(pluralRu(112, 'место', 'места', 'мест'), 'мест');
  });
}
