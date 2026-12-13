import 'package:flutter/material.dart';

import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';
import '../quiz_controller.dart';

/// Вариант ответа. Состояние передаётся цветом, иконкой и текстом для скринридера.
class AnswerOption extends StatelessWidget {
  const AnswerOption({
    super.key,
    required this.letter,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String letter;
  final String text;
  final AnswerState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color border) = switch (state) {
      AnswerState.correct => (AtlasColors.successBg, AtlasColors.success),
      AnswerState.wrong => (AtlasColors.errorBg, AtlasColors.accent),
      AnswerState.idle || AnswerState.dimmed =>
        (AtlasColors.surface, AtlasColors.surface),
    };
    final stateLabel = switch (state) {
      AnswerState.correct => ', правильный ответ',
      AnswerState.wrong => ', ваш ответ, неверно',
      AnswerState.idle || AnswerState.dimmed => '',
    };

    return Opacity(
      opacity: state == AnswerState.dimmed ? 0.5 : 1,
      child: Semantics(
        button: true,
        enabled: onTap != null,
        label: '$letter. $text$stateLabel',
        excludeSemantics: true,
        onTap: onTap,
        child: Material(
          color: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: border, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 16, 10),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AtlasColors.paper,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        letter,
                        style: AtlasText.monoSized(
                          13,
                          color: AtlasColors.ink,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        text,
                        style: AtlasText.bodySized(17, weight: FontWeight.w600),
                      ),
                    ),
                    if (state == AnswerState.correct)
                      const Icon(Icons.check, color: AtlasColors.success)
                    else if (state == AnswerState.wrong)
                      const Icon(Icons.close, color: AtlasColors.accent),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
