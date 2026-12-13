import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';

import '../../app/scopes.dart';

/// Тайлы OpenStreetMap. По правилам OSM нужен свой User-Agent
/// и видимая подпись «© OpenStreetMap» на экране с картой.
class AtlasTileLayer extends StatelessWidget {
  const AtlasTileLayer({super.key});

  static const String userAgentPackageName = 'kz.atlas.atlas';

  @override
  Widget build(BuildContext context) {
    if (!MapConfig.tilesEnabled(context)) return const SizedBox.shrink();
    return TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: userAgentPackageName,
    );
  }
}
