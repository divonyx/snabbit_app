import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../view/instant_sheet.dart';
import '../view/one_time_offer_sheet.dart';
import '../view/schedule_sheet.dart';

/// A city in the "We are live in" row + the areas shown below it.
///
/// NOTE: the area lists below are SAMPLE data (only Bangalore matches the
/// design). Replace with API data when the backend is ready.
class HomeCity {
  final String name;
  final IconData icon; // fallback when the PNG is missing
  final String asset; // assets/images/city_<name>.png (pink line-art)
  final List<String> areas;

  const HomeCity({
    required this.name,
    required this.icon,
    required this.asset,
    required this.areas,
  });
}

class HomeController extends GetxController {
  static const List<HomeCity> cities = [
    HomeCity(
      name: 'Bangalore',
      icon: Icons.castle_rounded,
      asset: 'assets/images/city_bangalore.png',
      areas: [
        'HSR',
        'Indiranagar',
        'Sarjapur',
        'Bellandur',
        'Jakkur',
        'Segehalli',
        'Bikasipura',
        'Jayanagar',
        'Singasandra',
        'Brookefield',
        'JP Nagar',
        'Tejaswini Nagar',
        'BTM Layout',
        'Koramangala',
        'Thanisandra',
      ],
    ),
    HomeCity(
      name: 'Delhi',
      icon: Icons.account_balance_rounded,
      asset: 'assets/images/city_delhi.png',
      areas: [
        'Dwarka',
        'Rohini',
        'Saket',
        'Vasant Kunj',
        'Janakpuri',
        'Pitampura',
        'Mayur Vihar',
        'Lajpat Nagar',
        'Greater Kailash',
        'Punjabi Bagh',
        'Hauz Khas',
        'Preet Vihar',
      ],
    ),
    HomeCity(
      name: 'Ghaziabad',
      icon: Icons.mosque_rounded,
      asset: 'assets/images/city_ghaziabad.png',
      areas: [
        'Indirapuram',
        'Vaishali',
        'Vasundhara',
        'Kaushambi',
        'Raj Nagar Extension',
        'Crossings Republik',
        'Siddharth Vihar',
        'Nehru Nagar',
        'Sahibabad',
      ],
    ),
    HomeCity(
      name: 'Greater Noida',
      icon: Icons.apartment_rounded,
      asset: 'assets/images/city_greater_noida.png',
      areas: [
        'Alpha 1',
        'Beta 1',
        'Gamma 1',
        'Delta 1',
        'Omega 1',
        'Pari Chowk',
        'Gaur City',
        'Knowledge Park',
        'Techzone 4',
      ],
    ),
    HomeCity(
      name: 'Gurugram',
      icon: Icons.location_city_rounded,
      asset: 'assets/images/city_gurugram.png',
      areas: [
        'DLF Phase 1',
        'DLF Phase 2',
        'DLF Phase 3',
        'Sector 56',
        'Sohna Road',
        'Golf Course Road',
        'Sushant Lok',
        'South City',
        'MG Road',
        'Palam Vihar',
        'Udyog Vihar',
        'Nirvana Country',
      ],
    ),
    HomeCity(
      name: 'Hyderabad',
      icon: Icons.fort_rounded,
      asset: 'assets/images/city_hyderabad.png',
      areas: [
        'Gachibowli',
        'Madhapur',
        'Kondapur',
        'Hitech City',
        'Banjara Hills',
        'Jubilee Hills',
        'Kukatpally',
        'Miyapur',
        'Manikonda',
        'Begumpet',
        'Financial District',
        'Nanakramguda',
      ],
    ),
    HomeCity(
      name: 'Kolkata',
      icon: Icons.architecture_rounded,
      asset: 'assets/images/city_kolkata.png',
      areas: [
        'Salt Lake',
        'New Town',
        'Rajarhat',
        'Ballygunge',
        'Behala',
        'Dum Dum',
        'Garia',
        'Tollygunge',
        'Howrah',
        'Park Street',
        'Jadavpur',
        'Alipore',
      ],
    ),
    HomeCity(
      name: 'Mumbai',
      icon: Icons.sailing_rounded,
      asset: 'assets/images/city_mumbai.png',
      areas: [
        'Andheri',
        'Bandra',
        'Borivali',
        'Powai',
        'Malad',
        'Goregaon',
        'Kandivali',
        'Juhu',
        'Worli',
        'Dadar',
        'Chembur',
        'Ghatkopar',
      ],
    ),
    HomeCity(
      name: 'Navi Mumbai',
      icon: Icons.waves_rounded,
      asset: 'assets/images/city_navi_mumbai.png',
      areas: [
        'Vashi',
        'Nerul',
        'Kharghar',
        'Belapur',
        'Airoli',
        'Panvel',
        'Seawoods',
        'Ghansoli',
        'Kopar Khairane',
        'Sanpada',
        'Ulwe',
      ],
    ),
    HomeCity(
      name: 'Noida',
      icon: Icons.apartment_rounded,
      asset: 'assets/images/city_noida.png',
      areas: [
        'Sector 62',
        'Sector 137',
        'Sector 50',
        'Sector 18',
        'Sector 76',
        'Sector 120',
        'Sector 75',
        'Sector 44',
        'Sector 128',
        'Sector 105',
        'Sector 168',
        'Sector 150',
      ],
    ),
    HomeCity(
      name: 'Pune',
      icon: Icons.fort_rounded,
      asset: 'assets/images/city_pune.png',
      areas: [
        'Baner',
        'Hinjewadi',
        'Wakad',
        'Kothrud',
        'Viman Nagar',
        'Kharadi',
        'Aundh',
        'Hadapsar',
        'Magarpatta',
        'Pimple Saudagar',
        'Balewadi',
        'Koregaon Park',
      ],
    ),
    HomeCity(
      name: 'Thane',
      icon: Icons.landscape_rounded,
      asset: 'assets/images/city_thane.png',
      areas: [
        'Ghodbunder Road',
        'Majiwada',
        'Kolshet',
        'Vartak Nagar',
        'Naupada',
        'Hiranandani Estate',
        'Kapurbawdi',
        'Pokhran Road',
        'Manpada',
        'Wagle Estate',
      ],
    ),
  ];

  /// false -> show "We're not live in your area yet" hero.
  /// TODO: set from API using the saved location.
  final isServiceable = false.obs;

  /// "Notify on launch" pressed for the current location.
  final isNotified = false.obs;

  /// Saved address shown next to "Location v" in the header.
  final address = ''.obs;

  /// Header lines: title (bold) + subtitle (grey, can be empty).
  final addressTitle = ''.obs;

  /// true -> new "Book a House Help" home (serviceable + home details done).
  /// false -> the "not live / We are live in" home.
  final showServiceable = false.obs;

  /// Saved addresses for the bottom sheet + which one is selected.
  final savedAddresses = <Map<String, dynamic>>[].obs;
  final selectedAddressId = ''.obs;
  final addressSubtitle = ''.obs;

  final selectedCity = 0.obs;

  HomeCity get currentCity => cities[selectedCity.value];

  String get _notifyKey => address.value.isEmpty ? 'unknown' : address.value;

  @override
  void onInit() {
    super.onInit();
    _loadLocation();
  }

  void _loadLocation() {
    address.value = Utils().getAddress();
    final lines = Utils().getAddressLines();
    addressTitle.value = lines.title;
    savedAddresses.assignAll(Utils().getSavedAddresses());
    selectedAddressId.value = Utils().getSelectedAddressId();
    addressSubtitle.value = lines.subtitle;
    // Set by the location flow (ServiceArea check).
    isServiceable.value = Utils().getBox('is_serviceable') == true;
    showServiceable.value = isServiceable.value;
    isNotified.value = Utils().getBox('notify_address') == _notifyKey;
  }

  /// Header tap: open the same location screen, refresh when we come back.
  Future<void> openLocation() async {
    await Get.toNamed(Routes.LOCATION, arguments: {'fromHome': true});
    _loadLocation();
  }

  void onNotify() {
    if (isNotified.value) return;
    isNotified.value = true;
    Utils().setBox('notify_address', _notifyKey);
    // TODO: call "notify on launch" API here.
  }

  void selectCity(int index) => selectedCity.value = index;

  void onReferNow() {
    Get.toNamed(Routes.REFER_AND_EARN);
  }

  /// Tap on a saved address in the sheet.
  void selectAddress(String id) {
    Utils().selectSavedAddress(id);
    Utils().setBox(
      'is_serviceable',
      ServiceArea.isServiceable(Utils().getAddress()),
    );
    _loadLocation();
    Get.back(); // close the sheet
  }

  /// "+ Add address": same search -> map -> details flow, then back here.
  void onAddAddress() {
    Get.back(); // close the sheet
    Get.toNamed(
      Routes.LOCATION,
      arguments: {'fromHome': true, 'addAddress': true},
    );
  }

  void onScheduleTap() {
    final ctx = Get.context;
    if (ctx != null) showScheduleSheet(ctx);
  }

  void onInstantTap() {
    final ctx = Get.context;
    if (ctx != null) showInstantSheet(ctx);
  }

  bool hasShownOneTimeOffer = false;

  void checkAndShowOneTimeOffer(BuildContext context) {
    if (hasShownOneTimeOffer) return;
    if (Utils().getBox('starter_pack_purchased') == true) return;
    hasShownOneTimeOffer = true;
    showOneTimeOfferSheet(context);
  }
}
