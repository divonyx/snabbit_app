import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/shared/device_notification_banner.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../view/instant_sheet.dart';
import '../view/one_time_offer_sheet.dart';
import '../view/schedule_sheet.dart';
import '../view/serviceable_home_view.dart';

class HomeCity {
  final String name;
  final IconData icon;
  final String asset;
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

  /// TODO: set from API using the saved location.
  final isServiceable = false.obs;

  final isNotified = false.obs;

  final address = ''.obs;

  final addressTitle = ''.obs;

  final showServiceable = false.obs;

  final savedAddresses = <Map<String, dynamic>>[].obs;
  final selectedAddressId = ''.obs;
  final addressSubtitle = ''.obs;

  final selectedCity = 0.obs;

  HomeCity get currentCity => cities[selectedCity.value];

  String get _notifyKey => address.value.isEmpty ? 'unknown' : address.value;

  bool _hasOpenedSavedSheetFromArgs = false;

  @override
  void onInit() {
    super.onInit();
    _loadLocation();
    _checkOpenSavedSheet();
  }

  @override
  void onReady() {
    super.onReady();
    _checkOpenSavedSheet();
  }

  void _checkOpenSavedSheet() {
    if (_hasOpenedSavedSheetFromArgs) return;
    final args = Get.arguments;
    if (args is Map && args['openSavedAddressSheet'] == true) {
      _hasOpenedSavedSheetFromArgs = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showSavedAddressSheet(this);
      });
    }
  }

  void _loadLocation() {
    address.value = Utils().getAddress();
    final lines = Utils().getAddressLines();
    addressTitle.value = lines.title;
    savedAddresses.assignAll(Utils().getSavedAddresses());
    selectedAddressId.value = Utils().getSelectedAddressId();
    addressSubtitle.value = lines.subtitle;

    final serviceable = address.value.isNotEmpty && ServiceArea.isServiceable(address.value);
    isServiceable.value = serviceable;
    showServiceable.value = serviceable;
    Utils().setBox('is_serviceable', serviceable);
    isNotified.value = Utils().isAddressNotified(address.value) ||
        Utils().getBox('notify_address') == _notifyKey;

    // Check if any registered area has now become serviceable
    checkAndTriggerLaunchNotifications();
  }

  void checkAndTriggerLaunchNotifications() {
    final list = Utils().getNotifiedAreas();
    if (list.isEmpty) return;

    for (final item in list) {
      final addr = (item['address'] ?? '').toString();
      final area = (item['area'] ?? '').toString();
      final alreadyNotified = item['isNotified'] == true;

      if (!alreadyNotified && addr.isNotEmpty && ServiceArea.isServiceable(addr)) {
        Utils().markAreaAsNotified(addr);
        final displayArea = area.isNotEmpty
            ? area
            : (addr.contains(',') ? addr.split(',').first.trim() : addr);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          DeviceNotificationBanner.show(
            title: 'service_launched_title'.trParams({'area': displayArea}),
            message: 'service_launched_body'.trParams({'area': displayArea}),
            onTap: () {
              isServiceable.value = true;
              showServiceable.value = true;
              Utils().setBox('is_serviceable', true);
            },
          );
        });
        break;
      }
    }
  }

  void loadLocation() => _loadLocation();

  Future<void> openLocation() async {
    await Get.toNamed(Routes.LOCATION, arguments: {'fromHome': true});
    _loadLocation();
  }

  void onNotify() {
    if (isNotified.value) return;
    isNotified.value = true;
    final currentAddr = address.value;
    final currentArea = addressTitle.value.isNotEmpty
        ? addressTitle.value
        : (currentAddr.isNotEmpty
            ? currentAddr.split(',').first.trim()
            : 'your_area'.tr);

    Utils().setBox('notify_address', _notifyKey);
    Utils().registerNotifiedArea(
      address: currentAddr,
      area: currentArea,
    );

    AppSnackbar.success(
      'notify_registered_msg'.trParams({'area': currentArea}),
      title: 'notify_registered_title'.tr,
    );
  }

  void selectCity(int index) => selectedCity.value = index;

  void onReferNow() {
    Get.toNamed(Routes.REFER_AND_EARN);
  }

  void selectAddress(String id) {
    Utils().selectSavedAddress(id);
    _loadLocation();
    Get.back();
  }

  void onAddAddress() {
    Get.back();
    Get.toNamed(
      Routes.LOCATION,
      arguments: {'fromHome': true, 'addAddress': true},
    );
  }

  void deleteAddress(String id) {
    Utils().deleteSavedAddress(id);
    _loadLocation();
  }

  void editAddress(Map<String, dynamic> item) {
    Get.back();
    Get.toNamed(
      Routes.LOCATION_MAP,
      arguments: {
        'fromHome': true,
        'isEditing': true,
        'editAddressId': item['id'],
        'editItem': item,
        'address': item['address'],
        'lat': item['lat'],
        'lng': item['lng'],
      },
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
