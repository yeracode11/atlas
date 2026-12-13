import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../shared/widgets/passport_stamp.dart';
import '../../../shared/widgets/round_icon_button.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';
import '../quiz_controller.dart';

/// Экран итога: счёт, штамп страны, повтор или переход в паспорт.
class QuizResultView extends StatelessWidget {
  const QuizResultView({
    super.key,
    required this.country,
    required this.score,
    required this.total,
    required this.date,
    required this.onClose,
    required this.onRestart,
    required this.onOpenPassport,
  });

  final Country country;
  final int score;
  final int total;
  final DateTime date;
  final VoidCallback onClose;
  final VoidCallback onRestart;
  final VoidCallback onOpenPassport;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RoundIconButton(
                  icon: Icons.close,
                  tooltip: 'Закрыть',
                  onPressed: onClose,
                ),
                const SizedBox(height: 32),
                Text(
                  'КВИЗ ПРОЙДЕН · ${country.name.toUpperCase()}',
                  style: AtlasText.mono,
                ),
                const SizedBox(height: 8),
                Semantics(
                  label: 'Результат: $score из $total',
                  excludeSemantics: true,
                  child: Text('$score/$total', style: AtlasText.score),
                ),
                const SizedBox(height: 8),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    scoreNote(score, total),
                    style: AtlasText.bodySized(
                      16,
                      color: AtlasColors.inkSoft,
                      lineHeight: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Center(
                  child: PassportStamp(
                    code: country.code,
                    size: 180,
                    angleDegrees: -10,
                    top: 'ATLAS · ${country.nativeName}',
                    bottom: stampDateLabel(date),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'Штамп добавлен в паспорт',
                    style: AtlasText.bodySized(14, color: AtlasColors.muted),
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onRestart,
                        child: const Text('Ещё раз'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: onOpenPassport,
                        child: const Text('В паспорт'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
