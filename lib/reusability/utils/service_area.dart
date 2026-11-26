import '../../app/modules/home/controller/home_controller.dart';
import 'utils.dart';

/// Decides whether Snabbit serves an address.
///
/// TODO: replace with the real serviceability API (send lat/lng, get bool).
/// Until then an address is "serviceable" when it mentions one of the live
/// cities / areas listed in [HomeController.cities] or dynamically launched areas.
class ServiceArea {
  ServiceArea._();

  static const Map<String, List<String>> _aliases = {
    'Bangalore': ['bengaluru'],
    'Gurugram': ['gurgaon'],
  };

  /// Name of the live city found in [address], or '' when none.
  static String cityOf(String address) {
    final text = address.toLowerCase();
    // Longest names first so "Navi Mumbai" wins over "Mumbai".
    final cities = [...HomeController.cities]
      ..sort((a, b) => b.name.length.compareTo(a.name.length));

    for (final c in cities) {
      final names = [c.name.toLowerCase(), ...?_aliases[c.name]];
      if (names.any(text.contains)) return c.name;
    }
    for (final c in cities) {
      for (final area in c.areas) {
        if (area.length >= 5 && text.contains(area.toLowerCase())) {
          return c.name;
        }
      }
    }

    // Check dynamically launched areas in storage
    final launched = Utils().getLaunchedAreas();
    for (final item in launched) {
      if (item.trim().isNotEmpty && text.contains(item.toLowerCase().trim())) {
        return item;
      }
    }

    return '';
  }

  static bool isServiceable(String address) => cityOf(address).isNotEmpty;

  static void launchArea(String areaOrCity) {
    if (areaOrCity.trim().isEmpty) return;
    Utils().addLaunchedArea(areaOrCity.trim());
  }
}
