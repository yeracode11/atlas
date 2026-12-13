import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/almaty_quiz.dart';
import '../../shared/ru_plural.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Вкладка «Квиз»: приглашение пройти квиз про Алматы и лучший результат.
class QuizIntroScreen extends StatelessWidget {
  const QuizIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final best = ProgressScope.of(context).bestQuizScore;
    final total = almatyQuiz.length;
    final topics = {for (final q in almatyQuiz) q.topic.toLowerCase()}.join(', ');

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 32),
        children: [
          SizedBox(
            height: 44,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                'Квиз',
                style: AtlasText.display(28, letterSpacing: -1),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AtlasColors.ink,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$total ${pluralRu(total, 'ВОПРОС', 'ВОПРОСА', 'ВОПРОСОВ')}'
                  ' · ~3 МИН',
                  style: AtlasText.monoSized(12, color: AtlasColors.onInkFaint),
                ),
                const SizedBox(height: 10),
                Semantics(
                  header: true,
                  child: Text(
                    'Что ты знаешь об Алматы?',
                    style: AtlasText.display(
                      26,
                      color: AtlasColors.onInk,
                      letterSpacing: -0.5,
                      lineHeight: 32,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Темы: $topics.',
                  style: AtlasText.bodySized(
                    14,
                    color: AtlasColors.onInkMuted,
                    lineHeight: 20,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => openQuiz(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AtlasColors.accent,
                  ),
                  child: Text(best == null ? 'Начать квиз' : 'Пройти ещё раз'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AtlasColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: MergeSemantics(
              child: Row(
                children: [
                  Text(
                    best == null ? '—' : '$best/$total',
                    style: AtlasText.display(28, weight: FontWeight.w700),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      best == null
                          ? 'Квиз ещё не пройден'
                          : 'Лучший результат. Попробуй ответить на все вопросы.',
                      style: AtlasText.small,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Подсказка: ответы есть в карточках мест.',
            style: AtlasText.small,
          ),
        ],
      ),
    );
  }
}
