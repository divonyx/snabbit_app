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
      'please_enter_mobile_number': 'Please enter mobile number',
      'please_enter_valid_mobile': 'Please enter valid @digits-digit mobile number',
      'mobile_number_start_digits': 'Mobile number must start with 6, 7, 8 or 9',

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
      'male': 'Male',
      'female': 'Female',
      'other': 'Other',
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
      'please_enter_name': 'Please enter your name',
      'name_min_length': 'Name must be at least 2 characters',
      'name_letters_only': 'Name should only contain letters',
      'please_select_gender': 'Please select your gender',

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
      'notify_registered_title': 'Notification Scheduled',
      'notify_registered_msg': "We'll notify your device as soon as Snabbit launches service in @area!",
      'service_launched_title': '🎉 Service now live in @area!',
      'service_launched_body': 'Now Snabbit is providing service in your selected area. Tap to book your house help right away!',
      'your_area': 'your area',
      'book_now': 'Book now',
      'refer_title': 'Refer a friend in a live area',
      'refer_sub': 'They get ₹50 OFF on their first booking',
      'refer_now': 'Refer now',
      'we_are_live_in': 'We are live in',
      'one_expert': 'One Expert who can do it all',
      'experts_vetted': 'Experts Vetted for Quality',
      'top_rated_experts': 'Top Rated Experts',
      'professionally_trained': 'Professionally Trained',
      'background_verified': 'Background Verified',
      'coming_soon': 'Coming soon',
      'logout': 'Log out',
      'book_house_help': 'Book a House Help',
      'schedule': 'Schedule',
      'pick_your_time': 'Pick your time',
      'instant': 'Instant',
      'one_expert_does_all': 'One Expert that does it all',
      'one_help': 'One help who can do it all',
      'expert_vetted': 'Snabbit Expert vetted for quality',
      'made_in_india': 'MADE IN INDIA WITH',
      'saved_address': 'Saved Address',
      'add_address': 'Add address',
      'selected': 'Selected',
      'many_more': 'Many More',
      'introducing': 'Introducing ',
      'add_experts_started': 'Add 2 more experts to get started',
      'starter_pack': 'Starter Pack',
      'starter_pack_badge': 'STARTER\nPACK',
      'ends_in': 'Ends in',

      // Services Names
      'house_cleaning': 'House Cleaning',
      'dusting_wiping': 'Dusting & Wiping',
      'bathroom_cleaning': 'Bathroom Cleaning',
      'wash_fold_arrange': 'Wash, Fold & Arrange',
      'cleaning_dishes': 'Cleaning Dishes',
      'and_many_more': 'And many more',
      'kitchen_cleaning': 'Kitchen Cleaning',
      'home_care': 'Home Care',
      'dusting': 'Dusting',
      'everyday_cleaning': 'Everyday Cleaning',
      'gardening': 'Gardening',
      'laundry': 'Laundry',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'Invite your friends to get rewards',
      'invite_friend_to_try': 'Invite your friend to try Snabbit',
      'refer_and_earn': 'Refer & Earn',
      'you_get': 'You get',
      'they_get': 'They get',
      'on_successful_referrals': 'on successful referrals',
      'after_first_booking': 'after 1st booking',
      'after_their_1st_booking': 'after their 1st booking',
      'on_their_1st_booking': 'on their 1st booking',
      'copy_link': 'Copy Link',
      'share': 'Share',
      'link_copied': 'Link copied',
      'copied': 'Copied.',
      'how_it_works': 'How it works',
      'how_it_works_q': 'How it works?',
      'step_share': 'Share your referral link',
      'step_friend_gets': 'Your friend gets ₹50 after their 1st booking',
      'step_you_get': 'You get ₹200 after every successful referral',
      'invite_via_whatsapp': 'Invite via WhatsApp',
      'rewards_note':
          "Note: Rewards don't apply to shared devices or addresses.",
      'choose_a_friend': 'Choose a friend',
      'search': 'Search',
      'all_contacts': 'All contacts',
      'send': 'Send',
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
      'service_not_available_at_address':
          "This service isn't available at your address yet",

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'help': 'Help',
      'wallet': 'Wallet',
      'my_wallet': 'My Wallet',
      'all_offers': 'All Offers',
      'no_active_offers': 'No active offers',
      'view_offers': 'View offers',
      'help_support': 'Help & Support',
      'get_quick_help': 'Get Quick Help',
      'manage_account': 'Manage Account',
      'saved_addresses': 'Saved Addresses',
      'app_version': 'App version',
      'manage_experts': 'Manage Experts',
      'your_experts': 'Your Experts',
      'all_experts_visited_you': 'All Experts who visited you appear here',
      'why_not_make_booking': 'Why not make a booking right away?',
      'favorite_experts': 'Favorite Experts',
      'add_2_experts': 'Add 2 Experts',
      'account_preferences': 'Account Preferences',
      'claim_coupon': 'Claim coupon',
      'others': 'Others',
      'fav': 'fav',

      // =============================================================
      // EDIT PROFILE
      // =============================================================
      'edit_profile': 'Edit profile',
      'name': 'Name',
      'email_optional': 'E-mail (Optional)',
      'enter_your_email': 'Enter your email',
      'phone_number': 'Phone number',
      'gender': 'Gender',
      'update': 'Update',
      'please_enter_valid_email': 'Please enter a valid email address',
      'please_enter_phone_number': 'Please enter your phone number',
      'please_enter_valid_10_phone': 'Please enter a valid 10-digit phone number',
      'profile_updated_successfully': 'Profile updated successfully',

      // =============================================================
      // SAVED ADDRESS SHEET
      // =============================================================
      'no_saved_addresses': 'No saved addresses',
      'add_address_desc':
          'Add an address to make your booking experience faster and easier.',
      'are_you_sure_delete_address':
          'Are you sure you want to delete this address?',
      'yes_delete': 'Yes, delete',
      'edit': 'Edit',
      'delete': 'Delete',

      // =============================================================
      // WALLET SCREEN
      // =============================================================
      'available_balance': 'Available Balance',
      'cash': 'Cash',
      'bonus': 'Bonus',
      'add_money': 'Add money',
      'add_money_coming_soon': 'Add money coming soon',
      'transactions': 'Transactions',
      'no_transactions_yet': 'No transactions yet',
      'have_a_coupon_code': 'Have a coupon code?',
      'add_coupon': 'Add Coupon',
      'enter_coupon_code': 'Enter coupon code',
      'invalid_coupon_code': 'Invalid coupon code',
      'coupon_applied_success': 'Coupon "@code" applied successfully!',
      'popular': 'POPULAR',
      'payment_options': 'Payment options',
      'to_pay': 'To Pay:',
      'credit_debit_cards': 'Credit & Debit Cards',
      'add_new_card': 'Add New Card',
      'other_options': 'Other options',
      'pay_later': 'Pay Later',
      'net_banking': 'Net Banking',
      'money_added_success': '₹@amount added to wallet successfully!',
      'money_added_to_wallet': 'Money Added to Wallet',
      'add_card': 'Add Card',
      'card_number': 'Card Number',
      'tap_to_scan_card_nfc': 'Tap to scan card with NFC',
      'expiry': 'Expiry',
      'cvv': 'CVV',
      'pay_amount': 'Pay ₹@amount',
      'invalid_card_number': 'Invalid card number (16 digits required)',
      'invalid_expiry_date': 'Invalid expiry date (MM/YY)',
      'invalid_cvv': 'Invalid CVV (3 digits)',
      'nfc_scan_hint': 'Hold your contactless card near your phone',
      'tap_your_card': 'Tap Your Card!',
      'no_card_detected': 'No Card Detected!',
      'place_device_against_card':
          'Place the back of your device\nagainst card/NFC Reader',
      'nfc_disclaimer':
          '(This feature can be used only with your contactless debit/credit card. To check, look for the wi-fi symbol on your card )',
      'allow_nfc_access': 'Allow NFC Access',
      'nfc_permission_desc':
          'Snabbit needs NFC permission to scan your contactless card. Please allow access to continue.',
      'allow': 'Allow',
      'dont_allow': "Don't Allow",
      'wallets': 'Wallets',
      'amazon_pay_balance': 'Amazon Pay Balance',
      'link_account': 'Link Account',
      'bajaj_pay': 'Bajaj Pay',
      'mobikwik_wallet': 'Mobikwik Wallet',
      'ola_money': 'Ola Money',
      'paytm_wallet': 'Paytm Payments Bank Wallet',
      'phonepe': 'PhonePe',
      'pay_later_options': 'Pay Later Options',
      'amazon_pay_later': 'Amazon Pay Later',
      'pay': 'Pay',
      'netbanking': 'Netbanking',
      'search_banks': 'Search banks',
      'popular_banks': 'Popular Banks',
      'no_banks_found': 'No banks found',
      'are_you_sure_exit': 'Are you sure you want to exit?',
      'exit_payment_desc': "You're one step from completing payment.",
      'exit_anyway': 'Exit anyway',
      'stay': 'Stay',
      'payment_failed': 'Payment failed',
      'payment_failed_desc':
          'If the amount was deducted from your source account, refund will be processed within 5-7 business days.',
      'retry_payment': 'Retry payment',
      'wallet_recharge_pending': 'Wallet recharge pending',
      'wallet_recharge_failed': 'Wallet recharge failed',
      'wallet_recharge_success': 'Wallet recharge successful',
      'processing': 'Processing...',
      'failed': 'Failed',
      'success': 'Success',

      // =============================================================
      // HELP AND SUPPORT SCREEN
      // =============================================================
      'recent_visits': 'Recent visits',
      'booking_details': 'Booking details',
      'other_visits': 'Other visits',
      'no_active_refunds': 'No active refunds',
      'get_help_other_queries': 'Get help with other queries',
      'view_more': 'View more',
      'view_less': 'View less',
      'all_faqs': 'All FAQs',
      'no_results_found': 'No results found',
      'frequently_asked': 'Frequently Asked',
      'booking': 'Booking',
      'account': 'Account',
      'payments': 'Payments',
      'feedback': 'Feedback',
      'safety': 'Safety',
      'home_salon': 'Home Salon',

      // =============================================================
      // MANAGE ACCOUNT SCREEN
      // =============================================================
      'actions': 'Actions',
      'policies_and_others': 'Policies and Others',
      'refund_and_cancellation_policy': 'Refund and Cancellation Policy',
      'manage_data': 'Manage Data',

      // =============================================================
      // ALL OFFERS SCREEN
      // =============================================================
      'all_offers_subtitle':
          "We'll automatically apply the offer that saves you the most",
      'add_offer_code': 'Add offer code',
      'add_offer': 'Add offer',
      'no_offers_right_now':
          "No offers right now,\nbut you're getting our best price",
      'invalid_offer_code': 'Invalid offer code',
      'enter_offer_code': 'Please enter an offer code',
      'offer_applied_success': 'Offer "@code" applied successfully!',
      'offer_removed': 'Offer removed',
      'applied': 'Applied',

      // =============================================================
      // LOGOUT BOTTOM SHEET
      // =============================================================
      'logout_confirm_title': 'Are you sure you want to\nlog out ?',
      'yes_logout': 'Yes, Logout',

      // =============================================================
      // MANAGE DATA BOTTOM SHEET
      // =============================================================
      'delete_data_confirm_title':
          'Are you sure you want to\ndelete user data?',
      'delete_data_description':
          'Deleting your account will permanently remove your packs, wallet balance, bookings, and all associated data. This action cannot be undone.',
      'enter_delete_hint': 'Enter "Delete"',
      'confirm': 'Confirm',

      // =============================================================
      // REFUND STATUS SCREEN
      // =============================================================
      'refund_status': 'Refund Status',
      'no_refunds': 'No Refunds',
      'booking_id': 'Booking ID',
      'refunded_to': 'Refunded to',

      // =============================================================
      // SCHEDULE SCREEN & SHEETS
      // =============================================================
      'schedule_service': 'Schedule Service',
      'schedule_service_desc':
          'Select date, time, and frequency for your booking.',
      'select_duration': 'Select duration',
      'total_amount': 'Total amount',
      'select_date': 'Select Date',
      'select_start_time': 'Select Start Time',
      'morning': 'Morning',
      'afternoon': 'Afternoon',
      'evening': 'Evening',
      'sold_out': 'Sold Out',
      'extra': 'Extra',
      'remove': 'Remove',
      'add': 'Add',
      'added': 'Added',
      'slots_open_tonight': 'Slots open at 8 PM tonight',
      'notify_me': 'Notify me',
      'select_slot_time_notify': 'Select slot time to get notified',
      'notified_when_slots_open': 'You will be notified when slots open!',
      'starter_pack_activated': 'Starter Pack activated',
      'two_visits_offer': '2 visits for just ₹99',
      'two_visits_sub': '2 x 60 mins visit • ₹50/visit',
      'starter_pack_added': 'Starter pack added!',
      'starter_pack_removed': 'Starter pack removed',
      'saving_prefix': 'Saving',
      'with_starter_pack': 'with Starter Pack',
      'redeeming_visits': 'Redeeming 1 of 2 visits',
      'today': 'Today',
      'tomorrow': 'Tomorrow',
      'friday': 'Friday',

      // =============================================================
      // FAVORITE VIEW
      // =============================================================
      'unlock_favourites_desc':
          'Book your first service to\nunlock favourites',
      'favorite': 'favorite',

      // =============================================================
      // ONE TIME OFFER SHEET
      // =============================================================
      'one_time_offer': 'ONE TIME OFFER',
      'visits_for_prefix': '2 VISITS FOR ',
      'two_visits_detail': '2 x 60 mins visits',
      'at_price_each': 'at ₹50 each',
      'valid_days': 'Valid for 10 days',
      'buy_for_prefix': 'Buy for ₹99 ',
      'starter_pack_activated_msg':
          'Starter Pack activated! Enjoy 2 visits at ₹50 each.',

      // =============================================================
      // WHAT IS INCLUDED / MANY MORE SHEETS
      // =============================================================
      'what_is_included_q': 'What is included ?',
      'whats_included': "What's included",
      'expert_trained_to': 'The expert is trained to',
      'what_is_not_included': 'What is not included',
      'provide_equipments_note':
          'Please provide all necessary equipments for the expert',

      // =============================================================
      // POLICIES COMMON
      // =============================================================
      'last_updated': 'Last Updated',

      // =============================================================
      // LOCATION SCREEN
      // =============================================================
      'select_location': 'Select location',
      'locate_on_map': 'Locate on Map',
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
      'confirm_details': 'Confirm Details',
      'home_details': 'Home details',
      'skip': 'Skip',
      'continue': 'Continue',
      'personalize_title': 'Help us personalize your experience',
      'select_home_size': 'Select home size',
      'more_about_home': 'More about your home',
      'residents': 'Residents',
      'bathrooms': 'Bathrooms',
      'balconies': 'Balconies',
      'any_pets': 'Do you have any pets?',
      'no': 'No',
      'yes': 'Yes',
      'select_your_pet': 'Select your pet',
      'small_dog': 'Small Dog',
      'big_dog': 'Big Dog',
      'cat': 'Cat',
      'booking_confirmed_success': 'Booking confirmed successfully!',
    },

    // Gujarati
    'gu_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': "ભારતના હોમ એક્સપર્ટ્સ",
      'enter_mobile_number': 'મોબાઇલ નંબર દાખલ કરો',
      'proceed': 'આગળ વધો',
      'terms_prefix': 'આગળ વધીને, હું સ્વીકારું છું',
      'terms_of_use': 'ઉપયોગની શરતો',
      'privacy_policy': 'ગોપનીયતા નીતિ',
      'please_enter_mobile_number': 'કૃપા કરીને મોબાઇલ નંબર દાખલ કરો',
      'please_enter_valid_mobile': 'કૃપા કરીને માન્ય @digits-અંકનો મોબાઇલ નંબર દાખલ કરો',
      'mobile_number_start_digits': 'મોબાઇલ નંબર 6, 7, 8 અથવા 9 થી શરૂ થવો જોઈએ',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ઓટીપી દાખલ કરો',
      'sent_to': 'મોકલવામાં આવેલ',
      'resend_available_in': 'ફરીથી મોકલવા ઉપલબ્ધ',
      'resend_otp': 'ઓટીપી ફરીથી મોકલો',
      'verified': 'ચકાસાયેલ',
      'invalid_otp': 'અમાન્ય ઓટીપી, કૃપા કરીને ફરી પ્રયાસ કરો',
      'welcome': 'સ્નેબિટમાં આપનું સ્વાગત છે',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': "તમારું નામ શું છે?",
      'enter_your_name': 'તમારું નામ દાખલ કરો',
      'male': 'પુરુષ',
      'female': 'સ્ત્રી',
      'other': 'અન્ય',
      'continue_text': 'ચાલુ રાખો',
      'register_terms_prefix': "ચાલુ રાખીને, તમે સ્નેબિટના નિયમો સાથે સંમત થાઓ છો",
      'expert_safety': 'ઑડિયોનો ઉપયોગ કરીને એક્સપર્ટ સુરક્ષા સુવિધાઓ સહિત.',
      'youre_registered': "તમારી નોંધણી થઈ ગઈ છે!",
      'search_area_address': 'વિસ્તાર અથવા સરનામું શોધો',
      'move_pin': 'પિનને તમારા ચોક્કસ સ્થાન પર ખસેડો',
      'current_location': 'વર્તમાન સ્થાન',
      'confirm_location': 'સ્થાનની પુષ્ટિ કરો',
      'fetching_address': 'સરનામું મેળવી રહ્યું છે…',
      'selected_location': 'પસંદ કરેલ સ્થાન',
      'location_services_off': 'કૃપા કરીને સ્થાન સેવાઓ ચાલુ કરો',
      'location_permission_denied': 'સ્થાનની પરવાનગી જરૂરી છે',
      'location_permission_forever':
          'એપ્લિકેશન સેટિંગ્સમાંથી સ્થાનની પરવાનગી આપો',
      'location_fetch_failed': 'તમારું સ્થાન મેળવી શકાયું નથી',
      'something_went_wrong': 'કંઈક ખોટું થયું, કૃપા કરીને ફરી પ્રયાસ કરો',
      'no_data_found': 'કોઈ ડેટા મળ્યો નથી',
      'please_enter_name': 'કૃપા કરીને તમારું નામ દાખલ કરો',
      'name_min_length': 'નામ ઓછામાં ઓછા 2 અક્ષરોનું હોવું જોઈએ',
      'name_letters_only': 'નામમાં ફક્ત અક્ષરો હોવા જોઈએ',
      'please_select_gender': 'કૃપા કરીને તમારું લિંગ પસંદ કરો',

      // =============================================================
      // HOME SCREEN
      // =============================================================
      'location': 'સ્થાન',
      'home': 'હોમ',
      'my_bookings': 'મારા બુકિંગ્સ',
      'profile': 'પ્રોફાઇલ',
      'fastest_home_service': "ભારતની સૌથી ઝડપી હોમ સર્વિસ એપ",
      'not_live_title': "અમે હજી તમારા વિસ્તારમાં ઉપલબ્ધ નથી",
      'notify_on_launch': 'શરૂ થવા પર સૂચિત કરો',
      'youll_be_notified': "તમને સૂચિત કરવામાં આવશે",
      'notify_registered_title': 'સૂચના સેટ થઈ ગઈ!',
      'notify_registered_msg': "તમે પસંદ કરેલા વિસ્તાર @area માં Snabbit સેવા શરૂ થતાં જ તમારા ડિવાઇસ પર નોટિફિકેશન મળશે!",
      'service_launched_title': '🎉 હવેથી @area માં સેવા શરૂ થઈ ગઈ છે!',
      'service_launched_body': 'હવેથી તમારા પસંદ કરેલા વિસ્તાર (@area) માં Snabbit સેવા આપશે. હમણાં જ સેવાઓ બુક કરો!',
      'your_area': 'તમારા વિસ્તાર',
      'book_now': 'હવે બુક કરો',
      'refer_title': 'લાઈવ વિસ્તારમાં મિત્રને રેફર કરો',
      'refer_sub': 'તેમને તેમના પ્રથમ બુકિંગ પર ₹50 ની છૂટ મળે છે',
      'refer_now': 'હવે રેફર કરો',
      'we_are_live_in': 'અમે અહીં ઉપલબ્ધ છીએ',
      'one_expert': 'એક એક્સપર્ટ જે બધું કરી શકે છે',
      'experts_vetted': 'ગુણવત્તા માટે ચકાસાયેલ એક્સપર્ટ્સ',
      'top_rated_experts': 'ટોચના રેટિંગવાળા એક્સપર્ટ્સ',
      'professionally_trained': 'વ્યવસાયિક રીતે પ્રશિક્ષિત',
      'background_verified': 'બેકગ્રાઉન્ડ વેરિફાઇડ',
      'coming_soon': 'ટૂંક સમયમાં આવી રહ્યું છે',
      'logout': 'લૉગ આઉટ',
      'book_house_help': 'ઘરકામ સહાયક બુક કરો',
      'schedule': 'શેડ્યૂલ',
      'pick_your_time': 'તમારો સમય પસંદ કરો',
      'instant': 'ઇન્સ્ટન્ટ',
      'one_expert_does_all': 'એક એક્સપર્ટ જે બધું કરે છે',
      'one_help': 'એક સહાયક જે બધું કરી શકે છે',
      'expert_vetted': 'ગુણવત્તા માટે ચકાસાયેલ સ્નેબિટ એક્સપર્ટ',
      'made_in_india': 'MADE IN INDIA WITH',
      'saved_address': 'સાચવેલ સરનામું',
      'add_address': 'સરનામું ઉમેરો',
      'selected': 'પસંદ કરેલ',
      'many_more': 'ઘણા વધુ',
      'introducing': 'પ્રસ્તુત છે ',
      'add_experts_started': 'શરૂ કરવા માટે વધુ 2 એક્સપર્ટ્સ ઉમેરો',
      'starter_pack': 'સ્ટાર્ટર પેક',
      'starter_pack_badge': 'STARTER\nPACK',
      'ends_in': 'સમાપ્ત થાય છે',

      // Services Names
      'house_cleaning': 'ઘરની સફાઈ',
      'dusting_wiping': 'ડસ્ટિંગ અને લૂછવું',
      'bathroom_cleaning': 'બાથરૂમની સફાઈ',
      'wash_fold_arrange': 'ધોવા, વાળવા અને ગોઠવવા',
      'cleaning_dishes': 'વાસણ સાફ કરવા',
      'and_many_more': 'અને ઘણા વધુ',
      'kitchen_cleaning': 'રસોડાની સફાઈ',
      'home_care': 'હોમ કેર',
      'dusting': 'ડસ્ટિંગ',
      'everyday_cleaning': 'રોજિંદી સફાઈ',
      'gardening': 'બગીચાકામ',
      'laundry': 'લોન્ડ્રી',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'ઇનામો મેળવવા તમારા મિત્રોને આમંત્રિત કરો',
      'invite_friend_to_try': 'તમારા મિત્રને Snabbit અજમાવવા માટે આમંત્રિત કરો',
      'refer_and_earn': 'રેફર કરો અને કમાઓ',
      'you_get': 'તમને મળે છે',
      'they_get': 'તેમને મળે છે',
      'on_successful_referrals': 'સફળ રેફરલ્સ પર',
      'after_first_booking': 'પ્રથમ બુકિંગ પછી',
      'after_their_1st_booking': 'તેમના ૧લા બુકિંગ પછી',
      'on_their_1st_booking': 'તેમના ૧લા બુકિંગ પર',
      'copy_link': 'લિંક કૉપિ કરો',
      'share': 'શેર કરો',
      'link_copied': 'લિંક કૉપિ થઈ',
      'copied': 'કૉપિ થઈ.',
      'how_it_works': 'તે કેવી રીતે કાર્ય કરે છે',
      'how_it_works_q': 'તે કેવી રીતે કાર્ય કરે છે?',
      'step_share': 'તમારી રેફરલ લિંક શેર કરો',
      'step_friend_gets': 'તમારા મિત્રને તેમના પ્રથમ બુકિંગ પછી ₹50 મળે છે',
      'step_you_get': 'દરેક સફળ રેફરલ પછી તમને ₹200 મળે છે',
      'invite_via_whatsapp': 'WhatsApp દ્વારા આમંત્રિત કરો',
      'rewards_note':
          "નોંધ: વહેંચાયેલ ઉપકરણો અથવા સરનામાઓ પર ઇનામો લાગુ પડતા નથી.",
      'choose_a_friend': 'મિત્ર પસંદ કરો',
      'search': 'શોધો',
      'all_contacts': 'બધા સંપર્કો',
      'send': 'મોકલો',
      'contacts_permission_needed':
          'તમારા મિત્રોને આમંત્રિત કરવા માટે સંપર્કોની ઍક્સેસ આપો',
      'allow_contacts': 'સંપર્કોની પરવાનગી આપો',
      'no_contacts_found': 'કોઈ સંપર્કો મળ્યા નથી',
      'whatsapp_not_found': 'WhatsApp ઇન્સ્ટોલ કરેલ નથી',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'ગિફ્ટ હિસ્ટ્રી',
      'no_invite_claimed': 'કોઈ આમંત્રણ ક્લેમ કરેલ નથી',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'હજી સુધી કોઈ બુકિંગ નથી.\nતમારું પ્રથમ બુકિંગ કરો',
      'book_now': 'હવે બુક કરો',
      'view_all_bookings': 'બધા બુકિંગ જુઓ',
      'service_not_available_at_address':
          "આ સેવા હજી તમારા સરનામે ઉપલબ્ધ નથી",

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'help': 'મદદ',
      'wallet': 'વૉલેટ',
      'my_wallet': 'મારું વૉલેટ',
      'all_offers': 'બધી ઑફર્સ',
      'no_active_offers': 'કોઈ સક્રિય ઑફર્સ નથી',
      'view_offers': 'ઑફર્સ જુઓ',
      'help_support': 'મદદ અને સપોર્ટ',
      'get_quick_help': 'ઝડપી મદદ મેળવો',
      'manage_account': 'એકાઉન્ટ મેનેજ કરો',
      'saved_addresses': 'સાચવેલા સરનામા',
      'app_version': 'એપ્લિકેશન વર્ઝન',
      'manage_experts': 'એક્સપર્ટ્સ મેનેજ કરો',
      'your_experts': 'તમારા એક્સપર્ટ્સ',
      'all_experts_visited_you': 'તમારી મુલાકાત લીધેલ તમામ એક્સપર્ટ્સ અહીં દેખાશે',
      'why_not_make_booking': 'હમણાં જ બુકિંગ કેમ ન કરવું?',
      'favorite_experts': 'મનપસંદ એક્સપર્ટ્સ',
      'add_2_experts': '2 એક્સપર્ટ્સ ઉમેરો',
      'account_preferences': 'એકાઉન્ટ પસંદગીઓ',
      'claim_coupon': 'કૂપન ક્લેમ કરો',
      'others': 'અન્ય',
      'fav': 'મનપસંદ',

      // =============================================================
      // EDIT PROFILE
      // =============================================================
      'edit_profile': 'પ્રોફાઇલ સંપાદિત કરો',
      'name': 'નામ',
      'email_optional': 'ઇમેઇલ (વૈકલ્પિક)',
      'enter_your_email': 'તમારો ઇમેઇલ દાખલ કરો',
      'phone_number': 'ફોન નંબર',
      'gender': 'લિંગ',
      'update': 'અપડેટ કરો',
      'please_enter_valid_email': 'કૃપા કરીને માન્ય ઇમેઇલ સરનામું દાખલ કરો',
      'please_enter_phone_number': 'કૃપા કરીને તમારો ફોન નંબર દાખલ કરો',
      'please_enter_valid_10_phone': 'કૃપા કરીને માન્ય 10-અંકનો ફોન નંબર દાખલ કરો',
      'profile_updated_successfully': 'પ્રોફાઇલ સફળતાપૂર્વક અપડેટ થઈ',

      // =============================================================
      // SAVED ADDRESS SHEET
      // =============================================================
      'no_saved_addresses': 'કોઈ સાચવેલ સરનામું નથી',
      'add_address_desc':
          'તમારા બુકિંગ અનુભવને ઝડપી અને સરળ બનાવવા માટે સરનામું ઉમેરો.',
      'are_you_sure_delete_address':
          'શું તમે ખરેખર આ સરનામું કાઢી નાખવા માંગો છો?',
      'yes_delete': 'હા, કાઢી નાખો',
      'edit': 'સંપાદિત કરો',
      'delete': 'કાઢી નાખો',

      // =============================================================
      // WALLET SCREEN
      // =============================================================
      'available_balance': 'ઉપલબ્ધ બેલેન્સ',
      'cash': 'રોકડ',
      'bonus': 'બોનસ',
      'add_money': 'પૈસા ઉમેરો',
      'add_money_coming_soon': 'પૈસા ઉમેરવાની સુવિધા ટૂંક સમયમાં આવી રહી છે',
      'transactions': 'વ્યવહારો',
      'no_transactions_yet': 'હજુ સુધી કોઈ વ્યવહાર નથી',
      'have_a_coupon_code': 'શું તમારી પાસે કૂપન કોડ છે?',
      'add_coupon': 'કૂપન ઉમેરો',
      'enter_coupon_code': 'કૂપન કોડ દાખલ કરો',
      'invalid_coupon_code': 'અમાન્ય કૂપન કોડ',
      'coupon_applied_success': 'કૂપન "@code" સફળતાપૂર્વક લાગુ થઈ!',
      'popular': 'POPULAR',
      'payment_options': 'ચુકવણી વિકલ્પો',
      'to_pay': 'ચુકવવાપાત્ર:',
      'credit_debit_cards': 'ક્રેડિટ અને ડેબિટ કાર્ડ્સ',
      'add_new_card': 'નવું કાર્ડ ઉમેરો',
      'other_options': 'અન્ય વિકલ્પો',
      'pay_later': 'પે લેટર',
      'net_banking': 'નેટ બેંકિંગ',
      'money_added_success': 'વૉલેટમાં ₹@amount સફળતાપૂર્વક ઉમેરાયા!',
      'money_added_to_wallet': 'વૉલેટમાં પૈસા ઉમેર્યા',
      'add_card': 'કાર્ડ ઉમેરો',
      'card_number': 'કાર્ડ નંબર',
      'tap_to_scan_card_nfc': 'NFC સાથે કાર્ડ સ્કેન કરવા ટેપ કરો',
      'expiry': 'એક્સપાયરી',
      'cvv': 'સીવીવી',
      'pay_amount': 'ચૂકવો ₹@amount',
      'invalid_card_number': 'અમાન્ય કાર્ડ નંબર (16 અંક જરૂરી)',
      'invalid_expiry_date': 'અમાન્ય એક્સપાયરી તારીખ (MM/YY)',
      'invalid_cvv': 'અમાન્ય સીવીવી (3 અંક)',
      'nfc_scan_hint': 'તમારા કાર્ડને ફોન નજીક લાવો',
      'tap_your_card': 'તમારું કાર્ડ ટેપ કરો!',
      'no_card_detected': 'કોઈ કાર્ડ મળ્યું નથી!',
      'place_device_against_card':
          'તમારા ડિવાઇસની પાછળનો ભાગ\nકાર્ડ/NFC રીડર સામે રાખો',
      'nfc_disclaimer':
          '(આ સુવિધા ફક્ત તમારા કોન્ટેક્ટલેસ ડેબિટ/ક્રેડિટ કાર્ડ સાથે વાપરી શકાય છે. ચકાસવા માટે, તમારા કાર્ડ પર વાઇ-ફાઇ સિમ્બોલ જુઓ )',
      'allow_nfc_access': 'NFC ઍક્સેસની પરવાનગી આપો',
      'nfc_permission_desc':
          'સ્નેબિટને તમારા કાર્ડને સ્કેન કરવા માટે NFC પરવાનગીની જરૂર છે. કૃપા કરીને ચાલુ રાખવા પરવાનગી આપો.',
      'allow': 'પરવાનગી આપો',
      'dont_allow': 'પરવાનગી ન આપો',
      'wallets': 'Wallets',
      'amazon_pay_balance': 'Amazon Pay Balance',
      'link_account': 'Link Account',
      'bajaj_pay': 'Bajaj Pay',
      'mobikwik_wallet': 'Mobikwik Wallet',
      'ola_money': 'Ola Money',
      'paytm_wallet': 'Paytm Payments Bank Wallet',
      'phonepe': 'PhonePe',
      'pay_later_options': 'Pay Later Options',
      'amazon_pay_later': 'Amazon Pay Later',
      'pay': 'Pay',
      'netbanking': 'Netbanking',
      'search_banks': 'Search banks',
      'popular_banks': 'Popular Banks',
      'no_banks_found': 'કોઈ બેંક મળી નથી',
      'are_you_sure_exit': 'Are you sure you want to exit?',
      'exit_payment_desc': "You're one step from completing payment.",
      'exit_anyway': 'Exit anyway',
      'stay': 'Stay',
      'payment_failed': 'Payment failed',
      'payment_failed_desc':
          'If the amount was deducted from your source account, refund will be processed within 5-7 business days.',
      'retry_payment': 'Retry payment',
      'wallet_recharge_pending': 'Wallet recharge pending',
      'wallet_recharge_failed': 'Wallet recharge failed',
      'wallet_recharge_success': 'Wallet recharge successful',
      'processing': 'Processing...',
      'failed': 'Failed',
      'success': 'Success',

      // =============================================================
      // HELP AND SUPPORT SCREEN
      // =============================================================
      'recent_visits': 'તાજેતરની મુલાકાતો',
      'booking_details': 'બુકિંગ વિગતો',
      'other_visits': 'અન્ય મુલાકાતો',
      'no_active_refunds': 'કોઈ સક્રિય રિફંડ નથી',
      'get_help_other_queries': 'અન્ય પ્રશ્નો માટે મદદ મેળવો',
      'view_more': 'વધુ જુઓ',
      'view_less': 'ઓછું જુઓ',
      'all_faqs': 'બધા પ્રશ્નો (FAQs)',
      'no_results_found': 'કોઈ પરિણામ મળ્યું નથી',
      'frequently_asked': 'વારંવાર પૂછાતા પ્રશ્નો',
      'booking': 'બુકિંગ',
      'account': 'એકાઉન્ટ',
      'payments': 'ચુકવણીઓ',
      'feedback': 'પ્રતિસાદ',
      'safety': 'સુરક્ષા',
      'home_salon': 'હોમ સેલોન',

      // =============================================================
      // MANAGE ACCOUNT SCREEN
      // =============================================================
      'actions': 'ક્રિયાઓ',
      'policies_and_others': 'નીતિઓ અને અન્ય',
      'refund_and_cancellation_policy': 'રિફંડ અને રદ્દીકરણ નીતિ',
      'manage_data': 'ડેટા મેનેજ કરો',

      // =============================================================
      // ALL OFFERS SCREEN
      // =============================================================
      'all_offers_subtitle':
          "અમે આપમેળે તે ઑફર લાગુ કરીશું જે તમારી સૌથી વધુ બચત કરે છે",
      'add_offer_code': 'ઑફર કોડ ઉમેરો',
      'add_offer': 'ઑફર ઉમેરો',
      'no_offers_right_now':
          "હાલમાં કોઈ ઑફર્સ નથી,\nપરંતુ તમને અમારી શ્રેષ્ઠ કિંમત મળી રહી છે",
      'invalid_offer_code': 'અમાન્ય ઑફર કોડ',
      'enter_offer_code': 'કૃપા કરીને ઑફર કોડ દાખલ કરો',
      'offer_applied_success': 'ઑફર "@code" સફળતાપૂર્વક લાગુ થઈ!',
      'offer_removed': 'ઑફર દૂર કરવામાં આવી',
      'applied': 'લાગુ કરેલ',

      // =============================================================
      // LOGOUT BOTTOM SHEET
      // =============================================================
      'logout_confirm_title': 'શું તમે ખરેખર લૉગ આઉટ\nકરવા માંગો છો?',
      'yes_logout': 'હા, લૉગ આઉટ કરો',

      // =============================================================
      // MANAGE DATA BOTTOM SHEET
      // =============================================================
      'delete_data_confirm_title':
          'શું તમે ખરેખર વપરાશકર્તા ડેટા\nકાઢી નાખવા માંગો છો?',
      'delete_data_description':
          'તમારું એકાઉન્ટ ડિલીટ કરવાથી તમારા પેક, વૉલેટ બેલેન્સ, બુકિંગ અને તમામ સંબંધિત ડેટા કાયમ માટે દૂર થઈ જશે. આ ક્રિયા પૂર્વવત્ કરી શકાતી નથી.',
      'enter_delete_hint': '"Delete" દાખલ કરો',
      'confirm': 'પુષ્ટિ કરો',

      // =============================================================
      // REFUND STATUS SCREEN
      // =============================================================
      'refund_status': 'રિફંડ સ્થિતિ',
      'no_refunds': 'કોઈ રિફંડ નથી',
      'booking_id': 'બુકિંગ આઈડી',
      'refunded_to': 'રિફંડ ખાતું',

      // =============================================================
      // SCHEDULE SCREEN & SHEETS
      // =============================================================
      'schedule_service': 'સેવા શેડ્યૂલ કરો',
      'schedule_service_desc':
          'તમારા બુકિંગ માટે તારીખ, સમય અને આવર્તન પસંદ કરો.',
      'select_duration': 'સમયગાળો પસંદ કરો',
      'total_amount': 'કુલ રકમ',
      'select_date': 'તારીખ પસંદ કરો',
      'select_start_time': 'શરૂઆતનો સમય પસંદ કરો',
      'morning': 'સવાર',
      'afternoon': 'બપોર',
      'evening': 'સાંજ',
      'sold_out': 'સોલ્ડ આઉટ',
      'extra': 'વધારાનું',
      'remove': 'દૂર કરો',
      'add': 'ઉમેરો',
      'added': 'ઉમેરાયેલ',
      'slots_open_tonight': 'સ્લોટ્સ આજે રાત્રે 8 વાગ્યે ખુલશે',
      'notify_me': 'મને સૂચિત કરો',
      'select_slot_time_notify': 'સૂચના મેળવવા સ્લોટનો સમય પસંદ કરો',
      'notified_when_slots_open': 'જ્યારે સ્લોટ્સ ખુલશે ત્યારે તમને સૂચિત કરવામાં આવશે!',
      'starter_pack_activated': 'સ્ટાર્ટર પેક સક્રિય થયું',
      'two_visits_offer': 'માત્ર ₹99 માં 2 મુલાકાતો',
      'two_visits_sub': '2 x 60 મિનિટ મુલાકાત • ₹50/મુલાકાત',
      'starter_pack_added': 'સ્ટાર્ટર પેક ઉમેરાયું!',
      'starter_pack_removed': 'સ્ટાર્ટર પેક દૂર કરવામાં આવ્યું',
      'saving_prefix': 'બચત',
      'with_starter_pack': 'સ્ટાર્ટર પેક સાથે',
      'redeeming_visits': '2 માંથી 1 મુલાકાત રિડીમ કરી રહ્યા છીએ',
      'today': 'આજે',
      'tomorrow': 'આવતીકાલે',
      'friday': 'શુક્રવાર',

      // =============================================================
      // FAVORITE VIEW
      // =============================================================
      'unlock_favourites_desc':
          'મનપસંદ અનલૉક કરવા માટે\nતમારી પ્રથમ સેવા બુક કરો',
      'favorite': 'મનપસંદ',

      // =============================================================
      // ONE TIME OFFER SHEET
      // =============================================================
      'one_time_offer': 'વન ટાઇમ ઑફર',
      'visits_for_prefix': '2 મુલાકાતો માત્ર ',
      'two_visits_detail': '2 x 60 મિનિટ મુલાકાતો',
      'at_price_each': 'દરેક ₹50 માં',
      'valid_days': '10 દિવસ માટે માન્ય',
      'buy_for_prefix': '₹99 માં ખરીદો ',
      'starter_pack_activated_msg':
          'સ્ટાર્ટર પેક સક્રિય થયું! દરેક ₹50 માં 2 મુલાકાતોનો આનંદ લો.',

      // =============================================================
      // WHAT IS INCLUDED / MANY MORE SHEETS
      // =============================================================
      'what_is_included_q': 'શું શામેલ છે?',
      'whats_included': "શું શામેલ છે",
      'expert_trained_to': 'એક્સપર્ટ આ માટે પ્રશિક્ષિત છે',
      'what_is_not_included': 'શું શામેલ નથી',
      'provide_equipments_note':
          'કૃપા કરીને એક્સપર્ટ માટે તમામ જરૂરી સાધનો પ્રદાન કરો',

      // =============================================================
      // POLICIES COMMON
      // =============================================================
      'last_updated': 'છેલ્લે અપડેટ કરેલ',

      // =============================================================
      // LOCATION SCREEN
      // =============================================================
      'select_location': 'સ્થાન પસંદ કરો',
      'locate_on_map': 'નકશા પર શોધો',
      'search_results': 'શોધ પરિણામો',
      'current_location_away': 'તમારું વર્તમાન સ્થાન @dkm દૂર છે',
      'not_serviceable_here': "સ્નેબિટ હજી આ સ્થાન પર ઉપલબ્ધ નથી",
      'complete_details': 'સંપૂર્ણ વિગતો',
      'fill_address_details': 'નીચે સરનામાંની વિગતો ભરો',
      'houses_served_in': 'ઘરોમાં સેવા આપી',
      'flat_floor_no': 'ફ્લેટ નં. / ફ્લોર નં.',
      'building_tower_name': 'બિલ્ડિંગનું નામ / ટાવરનું નામ',
      'area': 'વિસ્તાર',
      'save_as': 'આ તરીકે સાચવો',
      'friends': 'મિત્રો',
      'confirm_details': 'વિગતોની પુષ્ટિ કરો',
      'home_details': 'ઘરની વિગતો',
      'skip': 'છોડો',
      'continue': 'ચાલુ રાખો',
      'personalize_title': 'તમારા અનુભવને વ્યક્તિગત કરવામાં અમારી સહાય કરો',
      'select_home_size': 'ઘરનું કદ પસંદ કરો',
      'more_about_home': 'તમારા ઘર વિશે વધુ',
      'residents': 'રહેવાસીઓ',
      'bathrooms': 'બાથરૂમ',
      'balconies': 'બાલ્કનીઓ',
      'any_pets': 'શું તમારી પાસે કોઈ પાલતુ પ્રાણી છે?',
      'no': 'ના',
      'yes': 'હા',
      'select_your_pet': 'તમારું પાલતુ પસંદ કરો',
      'small_dog': 'નાનો કૂતરો',
      'big_dog': 'મોટો કૂતરો',
      'cat': 'બિલાડી',
      'booking_confirmed_success': 'બુકિંગ સફળતાપૂર્વક કન્ફર્મ થયું!',
    },
  };
}
