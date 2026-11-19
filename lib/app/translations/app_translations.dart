import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // English
    'en_US': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': "India's Home Experts",
      'enter_mobile_number': 'Enter mobile number',
      'proceed': 'Proceed',
      'terms_prefix': 'By proceeding, I accept the',
      'terms_of_use': 'Terms of use',
      'privacy_policy': 'Privacy policy',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'Enter OTP',
      'sent_to': 'Sent to',
      'resend_available_in': 'Resend available in',
      'resend_otp': 'Resend OTP',
      'verified': 'Verified',
      'invalid_otp': 'Invalid OTP, please try again',
      'welcome': 'Welcome to Snabbit',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': "What's your name?",
      'enter_your_name': 'Enter your name',
      'male': 'Male', 'female': 'Female', 'other': 'Other',
      'continue_text': 'Continue',
      'register_terms_prefix': "By continuing, you agree to Snabbit's",
      'expert_safety': 'Including expert safety features using audio.',
      'youre_registered': "You're registered!",
      'search_area_address': 'Search an area or address',
      'move_pin': 'Move pin to your exact location',
      'current_location': 'Current Location',
      'confirm_location': 'Confirm Location',
      'fetching_address': 'Fetching address…',
      'selected_location': 'Selected location',
      'location_services_off': 'Please turn on location services',
      'location_permission_denied': 'Location permission is required',
      'location_permission_forever':
          'Allow location permission from app settings',
      'location_fetch_failed': 'Could not get your location',
      'something_went_wrong': 'Something went wrong, please try again',
      'no_data_found': 'No data found',

      // =============================================================
      // HOME SCREEN
      // =============================================================
      'location': 'Location',
      'home': 'Home',
      'my_bookings': 'My Bookings',
      'profile': 'Profile',
      'fastest_home_service': "India's fastest Home Service app",
      'not_live_title': "We're not live in your area yet",
      'notify_on_launch': 'Notify on launch',
      'youll_be_notified': "You'll be notified",
      'refer_title': 'Refer a friend in a live area',
      'refer_sub': 'They get ₹50 OFF on their first booking',
      'refer_now': 'Refer now',
      'we_are_live_in': 'We are live in',
      'one_expert': 'One Expert who can do it all',
      'experts_vetted': 'Experts Vetted for Quality',
      'top_rated_experts': 'Top Rated Experts',
      'professionally_trained': 'Professionally Trained',
      'background_verified': 'Background Verified',
      'coming_soon': 'Coming soon', 'logout': 'Log out',
      'book_house_help': 'Book a House Help', 'schedule': 'Schedule',
      'pick_your_time': 'Pick your time', 'instant': 'Instant',
      'one_expert_does_all': 'One Expert that does it all',
      'one_help': 'One help who can do it all',
      'expert_vetted': 'Snabbit Expert vetted for quality',
      'made_in_india': 'MADE IN INDIA WITH',
      'saved_address': 'Saved Address',
      'add_address': 'Add address',
      'selected': 'Selected',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'Invite your friends to get rewards',
      'refer_and_earn': 'Refer & Earn',
      'you_get': 'You get', 'they_get': 'They get',
      'on_successful_referrals': 'on successful referrals',
      'after_first_booking': 'after 1st booking',
      'how_it_works': 'How it works', 'how_it_works_q': 'How it works?',
      'step_share': 'Share your referral link',
      'step_friend_gets': 'Your friend gets ₹50 after their 1st booking',
      'step_you_get': 'You get ₹200 after every successful referral',
      'invite_via_whatsapp': 'Invite via WhatsApp',
      'rewards_note':
          "Note: Rewards don't apply to shared devices or addresses.",
      'choose_a_friend': 'Choose a friend', 'search': 'Search',
      'all_contacts': 'All contacts', 'send': 'Send',
      'contacts_permission_needed':
          'Allow contacts access to invite your friends',
      'allow_contacts': 'Allow contacts',
      'no_contacts_found': 'No contacts found',
      'whatsapp_not_found': 'WhatsApp is not installed',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'Gift History',
      'no_invite_claimed': 'No invite claimed',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'No bookings yet.\nMake your first booking',
      'book_now': 'Book now',
      'view_all_bookings': 'View all bookings',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'My Wallet', 'all_offers': 'All Offers',
      'no_active_offers': 'No active offers', 'view_offers': 'View offers',
      'help_support': 'Help & Support', 'get_quick_help': 'Get Quick Help',
      'manage_account': 'Manage Account', 'saved_addresses': 'Saved Addresses',
      'app_version': 'App version',

      // =============================================================
      // LOCATION SCREEN
      // =============================================================
      'select_location': 'Select location', 'locate_on_map': 'Locate on Map',
      'search_results': 'Search results',
      'current_location_away': 'Your current location is @dkm away',
      'not_serviceable_here': "Snabbit isn't available at this location yet",
      'complete_details': 'Complete Details',
      'fill_address_details': 'Fill in the address details below',
      'houses_served_in': 'houses served in',
      'flat_floor_no': 'Flat no. / Floor no.',
      'building_tower_name': 'Building name / Tower name',
      'area': 'Area',
      'save_as': 'Save as',
      'friends': 'Friends',
      'other': 'Other',
      'confirm_details': 'Confirm Details',
      'home_details': 'Home details', 'skip': 'Skip', 'continue': 'Continue',
      'personalize_title': 'Help us personalize your experience',
      'select_home_size': 'Select home size',
      'more_about_home': 'More about your home',
      'residents': 'Residents',
      'bathrooms': 'Bathrooms',
      'balconies': 'Balconies',
      'any_pets': 'Do you have any pets?', 'no': 'No', 'yes': 'Yes',
      'select_your_pet': 'Select your pet',
      'small_dog': 'Small Dog', 'big_dog': 'Big Dog', 'cat': 'Cat',
    },
  };
}
