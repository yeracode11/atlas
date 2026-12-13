import 'package:flutter/material.dart';

import '../../theme/atlas_text.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: AtlasText.h2),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 12),
          Text(trailing!, style: AtlasText.monoSized(12, letterSpacing: 0)),
        ],
      ],
    );
  }
}
