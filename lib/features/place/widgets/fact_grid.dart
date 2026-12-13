import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Сетка 2×N с ключевыми фактами о месте.
class FactGrid extends StatelessWidget {
  const FactGrid({super.key, required this.facts});

  final List<PlaceFact> facts;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < facts.length; i += 2) {
      if (rows.isNotEmpty) rows.add(const SizedBox(height: 10));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _FactTile(fact: facts[i])),
              const SizedBox(width: 10),
              Expanded(
                child: i + 1 < facts.length
                    ? _FactTile(fact: facts[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

class _FactTile extends StatelessWidget {
  const _FactTile({required this.fact});

  final PlaceFact fact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 78),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(fact.label, style: AtlasText.monoSized(11)),
            const SizedBox(height: 10),
            Text(fact.value, style: AtlasText.display(16, lineHeight: 21)),
          ],
        ),
      ),
    );
  }
}
