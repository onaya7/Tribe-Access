import 'package:map_launcher/map_launcher.dart';
import 'package:tribe/utils/logger.dart';

class MapHelpers {
  static Future<void> navigateWithMapLauncher({
    required double destLat,
    required double destLng,
    required String title,
  }) async {
    final availableMaps = await MapLauncher.installedMaps;
    if (availableMaps.isNotEmpty) {
      // Launch the first available map app with driving directions

      await availableMaps.first.showDirections(
        destination: Coords(destLat, destLng),
        destinationTitle: title,
      );
    } else {
      logger.e('No map applications available.');
    }
  }
}
