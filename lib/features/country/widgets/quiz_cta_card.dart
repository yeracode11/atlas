import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../data/progress_store.dart';
import '../../../shared/ru_plural.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Тёмная карточка-приглашение в квиз по стране.
class QuizCtaCard extends StatelessWidget {
  const QuizCtaCard({
    super.key,
    required this.country,
    required this.stamp,
    required this.onStart,
  });

  final Country country;
  final Stamp? stamp;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final count = country.quiz.length;
    final questions = pluralRu(count, 'вопрос', 'вопроса', 'вопросов');
    final best = stamp;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AtlasColors.ink,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'КВИЗ · $count ${questions.toUpperCase()} · ~2 МИН',
            style: AtlasText.monoSized(12, color: AtlasColors.onInkFaint),
          ),
          const SizedBox(height: 8),
          Text(
            'Проверь, что знаешь ${country.aboutName}',
            style: AtlasText.display(
              20,
              color: AtlasColors.onInk,
              lineHeight: 26,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  best == null
                      ? 'Награда — штамп в паспорт'
                      : 'Лучший результат — ${best.score}/${best.total}',
                  style: AtlasText.bodySized(13, color: AtlasColors.onInkMuted),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed: onStart,
                style: FilledButton.styleFrom(
                  backgroundColor: AtlasColors.accent,
                  foregroundColor: AtlasColors.onInk,
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 18),
                  textStyle: AtlasText.bodySized(15, weight: FontWeight.w600),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(best == null ? 'Начать' : 'Ещё раз'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
