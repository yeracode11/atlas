import 'package:flutter/material.dart';

import '../../app/app_nav.dart';
import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/almaty_quiz.dart';
import '../../data/models.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import 'quiz_controller.dart';
import 'widgets/answer_option.dart';
import 'widgets/quiz_result_view.dart';

/// Квиз про Алматы: вопросы по одному, разбор ответа, итог.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.questions = almatyQuiz,
    this.clock = DateTime.now,
  });

  final List<QuizQuestion> questions;

  /// Источник времени для даты на штампе (подменяется в тестах).
  final DateTime Function() clock;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final QuizController _quiz = QuizController(widget.questions);
  DateTime? _finishedAt;

  @override
  void initState() {
    super.initState();
    _quiz.addListener(_onQuizChanged);
  }

  @override
  void dispose() {
    _quiz.removeListener(_onQuizChanged);
    _quiz.dispose();
    super.dispose();
  }

  void _onQuizChanged() {
    if (_quiz.isDone && _finishedAt == null) {
      _finishedAt = widget.clock();
      ProgressScope.read(context).recordQuiz(_quiz.score);
    } else if (!_quiz.isDone) {
      _finishedAt = null;
    }
  }

  void _close() => Navigator.of(context).maybePop();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _quiz,
          builder: (context, _) {
            final finishedAt = _finishedAt;
            if (_quiz.isDone && finishedAt != null) {
              return QuizResultView(
                score: _quiz.score,
                total: _quiz.total,
                date: finishedAt,
                onClose: _close,
                onRestart: _quiz.restart,
                onOpenMyPlaces: () => goToTab(context, AppNav.myPlaces),
              );
            }
            return _QuestionView(quiz: _quiz, onClose: _close);
          },
        ),
      ),
    );
  }
}

class _QuestionView extends StatelessWidget {
  const _QuestionView({required this.quiz, required this.onClose});

  static const _letters = ['A', 'B', 'C', 'D', 'E', 'F'];

  final QuizController quiz;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final question = quiz.current;
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.close,
                      tooltip: 'Закрыть квиз',
                      onPressed: onClose,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _SegmentProgress(
                        total: quiz.total,
                        current: quiz.index,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      '${quiz.index + 1} / ${quiz.total}',
                      semanticsLabel:
                          'Вопрос ${quiz.index + 1} из ${quiz.total}',
                      style: AtlasText.monoSized(
                        13,
                        color: AtlasColors.ink,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text('АЛМАТЫ · ${question.topic}', style: AtlasText.mono),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 96),
                  child: Semantics(
                    header: true,
                    child: Text(question.question, style: AtlasText.question),
                  ),
                ),
                const SizedBox(height: 20),
                for (var i = 0; i < question.options.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  AnswerOption(
                    letter: _letters[i % _letters.length],
                    text: question.options[i],
                    state: quiz.stateOf(i),
                    onTap: quiz.isAnswered ? null : () => quiz.pick(i),
                  ),
                ],
                const Spacer(),
                const SizedBox(height: 16),
                if (quiz.isAnswered) ...[
                  _Feedback(question: question, correct: quiz.isCorrect),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: quiz.next,
                    child: Text(quiz.isLast ? 'Показать результат' : 'Дальше'),
                  ),
                ] else
                  const FilledButton(
                    onPressed: null,
                    child: Text('Выберите ответ'),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.question, required this.correct});

  final QuizQuestion question;
  final bool correct;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: AtlasColors.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  correct ? Icons.check_circle : Icons.cancel,
                  size: 20,
                  color: correct ? AtlasColors.success : AtlasColors.accent,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    correct
                        ? 'Верно!'
                        : 'Неверно. Правильный ответ — ${question.answer}',
                    style: AtlasText.display(
                      16,
                      color: correct ? AtlasColors.success : AtlasColors.accent,
                      lineHeight: 22,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              question.fact,
              style: AtlasText.bodySized(
                14,
                color: AtlasColors.inkSoft,
                lineHeight: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentProgress extends StatelessWidget {
  const _SegmentProgress({required this.total, required this.current});

  final int total;
  final int current;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: i < current
                      ? AtlasColors.ink
                      : i == current
                          ? AtlasColors.accent
                          : AtlasColors.track,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
