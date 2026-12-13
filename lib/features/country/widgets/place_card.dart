import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Карточка места в горизонтальной ленте.
class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
    required this.number,
    required this.opened,
    required this.onTap,
  });

  final Place place;
  final int number;
  final bool opened;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Semantics(
        button: true,
        label: '${place.tag}: ${place.name}, ${place.where}. '
            '${opened ? 'Открыто' : 'Не открыто'}',
        excludeSemantics: true,
        child: Material(
          color: AtlasColors.surface,
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 26,
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 10,
                        ),
                        alignment: Alignment.center,
                        decoration: const ShapeDecoration(
                          color: AtlasColors.paper,
                          shape: StadiumBorder(),
                        ),
                        child: Text(
                          place.tag,
                          style: AtlasText.bodySized(
                            12,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Spacer(),
                      if (opened)
                        const Icon(
                          Icons.check_circle,
                          size: 18,
                          color: AtlasColors.success,
                        )
                      else
                        Text(
                          number.toString().padLeft(2, '0'),
                          style: AtlasText.monoSized(12, letterSpacing: 0),
                        ),
                    ],
                  ),
                  const Spacer(),
                  Text(place.name, style: AtlasText.placeTitle),
                  const SizedBox(height: 4),
                  Text(place.where, style: AtlasText.small),
                  const SizedBox(height: 14),
                  const Divider(height: 1, color: AtlasColors.lineSoft),
                  const SizedBox(height: 12),
                  Text(
                    place.fact,
                    style: AtlasText.bodySized(14, lineHeight: 20),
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
