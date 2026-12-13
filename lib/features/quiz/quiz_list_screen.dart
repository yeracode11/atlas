import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/countries.dart';
import '../../data/models.dart';
import '../../data/progress_store.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/country_flag.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Вкладка «Квизы»: все страны и статус их квизов.
class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 32),
        children: [
          SizedBox(
            height: 44,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Semantics(
                header: true,
                child: Text(
                  'Квизы',
                  style: AtlasText.display(28, letterSpacing: -1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Пять вопросов о каждой стране. За прохождение — штамп в паспорт.',
            style: AtlasText.body,
          ),
          const SizedBox(height: 20),
          for (final country in countries) ...[
            _QuizRow(
              country: country,
              stamp: store.stampFor(country.code),
              onTap: () => openQuiz(context, country.code),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _QuizRow extends StatelessWidget {
  const _QuizRow({
    required this.country,
    required this.stamp,
    required this.onTap,
  });

  final Country country;
  final Stamp? stamp;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final count = country.quiz.length;
    final best = stamp;
    final status = best == null
        ? '$count ${pluralRu(count, 'вопрос', 'вопроса', 'вопросов')} · '
            'ещё не пройден'
        : 'Лучший результат — ${best.score}/${best.total}';
    return Semantics(
      button: true,
      label: 'Квиз: ${country.name}. $status',
      excludeSemantics: true,
      child: Material(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 68),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
              child: Row(
                children: [
                  CountryFlag(code: country.code),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(country.name, style: AtlasText.bodyStrong),
                        Text(status, style: AtlasText.small),
                      ],
                    ),
                  ),
                  if (best != null) ...[
                    const Icon(
                      Icons.verified_outlined,
                      size: 20,
                      color: AtlasColors.success,
                    ),
                    const SizedBox(width: 4),
                  ],
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AtlasColors.faint,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
