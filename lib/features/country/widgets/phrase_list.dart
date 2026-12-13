import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Фразы с переводом. Галочка отмечает фразу выученной.
class PhraseList extends StatelessWidget {
  const PhraseList({
    super.key,
    required this.phrases,
    required this.isLearned,
    required this.onLearned,
  });

  final List<Phrase> phrases;
  final bool Function(int index) isLearned;
  final void Function(int index) onLearned;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < phrases.length; i++) ...[
          if (i > 0) const SizedBox(height: 8),
          _PhraseRow(
            phrase: phrases[i],
            learned: isLearned(i),
            onLearned: () => onLearned(i),
          ),
        ],
      ],
    );
  }
}

class _PhraseRow extends StatelessWidget {
  const _PhraseRow({
    required this.phrase,
    required this.learned,
    required this.onLearned,
  });

  final Phrase phrase;
  final bool learned;
  final VoidCallback onLearned;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 6, 6),
      decoration: BoxDecoration(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              phrase.original,
              style: AtlasText.display(15, weight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              phrase.translation,
              textAlign: TextAlign.end,
              style: AtlasText.bodySized(14, color: AtlasColors.muted),
            ),
          ),
          IconButton(
            onPressed: learned ? null : onLearned,
            tooltip: learned
                ? 'Фраза «${phrase.original}» выучена'
                : 'Отметить «${phrase.original}» выученной',
            icon: Icon(learned ? Icons.check_circle : Icons.check_circle_outline),
            color: AtlasColors.faint,
            disabledColor: AtlasColors.success,
          ),
        ],
      ),
    );
  }
}
