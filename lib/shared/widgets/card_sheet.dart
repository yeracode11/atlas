import 'package:flutter/material.dart';

import '../../theme/atlas_text.dart';

/// Нижний лист с подробностями карточки (место, блюдо).
Future<void> showCardSheet(
  BuildContext context, {
  required String kicker,
  required String title,
  String? subtitle,
  required String body,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(kicker, style: AtlasText.mono),
            const SizedBox(height: 8),
            Text(title, style: AtlasText.display(26, lineHeight: 32)),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle, style: AtlasText.small),
            ],
            const SizedBox(height: 16),
            Text(body, style: AtlasText.bodySized(17, lineHeight: 24)),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Понятно'),
            ),
          ],
        ),
      ),
    ),
  );
}
