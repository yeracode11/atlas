import 'package:atlas/data/countries.dart';
import 'package:atlas/data/models.dart';
import 'package:atlas/data/progress_store.dart';
import 'package:atlas/features/quiz/quiz_controller.dart';
import 'package:atlas/shared/ru_plural.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('QuizController', () {
    late QuizController quiz;

    setUp(() => quiz = QuizController(countryByCode('JP').quiz));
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
    test('every country has a valid quiz and unique code', () {
      final codes = countries.map((c) => c.code).toSet();
      expect(codes.length, countries.length);
      for (final country in countries) {
        expect(country.quiz, isNotEmpty, reason: country.code);
        for (final q in country.quiz) {
          expect(q.answerIndex, inInclusiveRange(0, q.options.length - 1),
              reason: '${country.code}: ${q.question}');
          expect(q.options.toSet().length, q.options.length,
              reason: '${country.code}: ${q.question}');
        }
      }
      expect(countries.where((c) => c.featured), hasLength(1));
    });
  });

  group('ProgressStore', () {
    test('keeps the best quiz score', () {
      final store = ProgressStore();
      store.recordQuiz('JP', score: 4, total: 5, at: DateTime(2026, 12, 1));
      store.recordQuiz('JP', score: 2, total: 5, at: DateTime(2026, 12, 2));
      expect(store.stampFor('JP')!.score, 4);
    });

    test('tracks opened cards per country', () {
      final store = ProgressStore();
      final jp = countryByCode('JP');
      store.openCard(jp.cardKey(CardKind.place, 0));
      store.openCard(jp.cardKey(CardKind.place, 0));
      expect(store.openedFor(jp), 1);
      expect(store.openedOfKind(jp, CardKind.place), 1);
      expect(store.progressFor(jp), closeTo(1 / jp.cardCount, 1e-9));
    });
  });

  test('pluralRu', () {
    expect(pluralRu(1, 'день', 'дня', 'дней'), 'день');
    expect(pluralRu(3, 'день', 'дня', 'дней'), 'дня');
    expect(pluralRu(5, 'день', 'дня', 'дней'), 'дней');
    expect(pluralRu(11, 'день', 'дня', 'дней'), 'дней');
    expect(pluralRu(21, 'день', 'дня', 'дней'), 'день');
    expect(pluralRu(112, 'день', 'дня', 'дней'), 'дней');
  });
}
