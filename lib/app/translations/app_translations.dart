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

    // Gujarati
    'gu_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'ભારતના હોમ એક્સપર્ટ્સ',
      'enter_mobile_number': 'મોબાઇલ નંબર દાખલ કરો',
      'proceed': 'આગળ વધો',
      'terms_prefix': 'આગળ વધીને, હું સ્વીકારું છું',
      'terms_of_use': 'ઉપયોગની શરતો',
      'privacy_policy': 'ગોપનીયતા નીતિ',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ઓટીપી દાખલ કરો',
      'sent_to': 'મોકલ્યો',
      'resend_available_in': 'ફરીથી મોકલવા માટે ઉપલબ્ધ',
      'resend_otp': 'ઓટીપી ફરીથી મોકલો',
      'verified': 'ચકાસાયેલ',
      'invalid_otp': 'અમાન્ય ઓટીપી, કૃપા કરીને ફરી પ્રયાસ કરો',
      'welcome': 'સ્નેબિટ માં આપનું સ્વાગત છે',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'તમારું નામ શું છે?',
      'enter_your_name': 'તમારું નામ દાખલ કરો',
      'male': 'પુરુષ', 'female': 'સ્ત્રી', 'other': 'અન્ય',
      'continue_text': 'ચાલુ રાખો',
      'register_terms_prefix': 'ચાલુ રાખીને, તમે સ્નેબિટ ની',
      'expert_safety':
          'જેમાં ઑડિયોનો ઉપયોગ કરતી નિષ્ણાત સુરક્ષા સુવિધાઓ શામેલ છે.',
      'youre_registered': 'તમે રજીસ્ટર થઈ ગયા છો!',
      'search_area_address': 'વિસ્તાર અથવા સરનામું શોધો',
      'move_pin': 'પિનને તમારા ચોક્કસ સ્થાન પર ખસેડો',
      'current_location': 'વર્તમાન સ્થાન',
      'confirm_location': 'સ્થાન કન્ફર્મ કરો',
      'fetching_address': 'સરનામું મેળવી રહ્યા છીએ…',
      'selected_location': 'પસંદ કરેલું સ્થાન',
      'location_services_off': 'કૃપા કરીને લોકેશન સેવા ચાલુ કરો',
      'location_permission_denied': 'લોકેશન પરવાનગી જરૂરી છે',
      'location_permission_forever': 'એપ સેટિંગ્સમાંથી લોકેશન પરવાનગી આપો',
      'location_fetch_failed': 'તમારું સ્થાન મળી શક્યું નહીં',
      'something_went_wrong': 'કંઈક ખોટું થયું, ફરી પ્રયાસ કરો',
      'no_data_found': 'કોઈ ડેટા મળ્યો નથી',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'ઇનામ મેળવવા માટે તમારા મિત્રોને આમંત્રિત કરો',
      'refer_and_earn': 'રેફર કરો અને કમાઓ',
      'you_get': 'તમને મળશે',
      'they_get': 'તેમને મળશે',
      'on_successful_referrals': 'સફળ રેફરલ પર',
      'after_first_booking': 'પ્રથમ બુકિંગ પછી',
      'how_it_works': 'તે કેવી રીતે કાર્ય કરે છે',
      'how_it_works_q': 'તે કેવી રીતે કાર્ય કરે છે?',
      'step_share': 'તમારી રેફરલ લિંક શેર કરો',
      'step_friend_gets': 'તમારા મિત્રને પ્રથમ બુકિંગ પછી ₹50 મળશે',
      'step_you_get': 'દરેક સફળ રેફરલ પર તમને ₹200 મળશે',
      'invite_via_whatsapp': 'WhatsApp દ્વારા આમંત્રિત કરો',
      'rewards_note':
          'નોંધ: શેર કરેલા ડિવાઇસ અથવા સરનામાં પર ઇનામ લાગુ પડતા નથી.',
      'choose_a_friend': 'મિત્ર પસંદ કરો',
      'search': 'શોધો',
      'all_contacts': 'બધા સંપર્કો',
      'send': 'મોકલો',
      'contacts_permission_needed':
          'તમારા મિત્રોને આમંત્રિત કરવા માટે કોન્ટેક્ટ્સની ઍક્સેસ આપો',
      'allow_contacts': 'કોન્ટેક્ટ્સની ઍક્સેસ આપો',
      'no_contacts_found': 'કોઈ સંપર્ક મળ્યો નથી',
      'whatsapp_not_found': 'WhatsApp ઇન્સ્ટોલ કરેલું નથી',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'ગિફ્ટનો ઇતિહાસ',
      'no_invite_claimed': 'કોઈ આમંત્રણનો લાભ લેવામાં આવ્યો નથી',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'હજુ સુધી કોઈ બુકિંગ નથી.\nતમારું પ્રથમ બુકિંગ કરો',
      'book_now': 'હમણાં બુક કરો',
      'view_all_bookings': 'બધા બુકિંગ જુઓ',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'મારું વૉલેટ',
      'all_offers': 'બધી ઑફર્સ',
      'no_active_offers': 'કોઈ સક્રિય ઑફર નથી',
      'view_offers': 'ઑફર્સ જુઓ',
      'help_support': 'મદદ અને સપોર્ટ',
      'get_quick_help': 'ઝડપી મદદ મેળવો',
      'manage_account': 'એકાઉન્ટ મેનેજ કરો',
      'saved_addresses': 'સાચવેલા સરનામાં',
      'app_version': 'એપ વર્ઝન',
    },

    // Hindi
    'hi_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'भारत के होम एक्सपर्ट्स',
      'enter_mobile_number': 'मोबाइल नंबर दर्ज करें',
      'proceed': 'आगे बढ़ें',
      'terms_prefix': 'आगे बढ़कर, मैं स्वीकार करता/करती हूँ',
      'terms_of_use': 'उपयोग की शर्तें',
      'privacy_policy': 'गोपनीयता नीति',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ओटीपी दर्ज करें',
      'sent_to': 'भेजा गया',
      'resend_available_in': 'दोबारा भेजने के लिए उपलब्ध',
      'resend_otp': 'ओटीपी दोबारा भेजें',
      'verified': 'सत्यापित',
      'invalid_otp': 'अमान्य ओटीपी, कृपया पुनः प्रयास करें',
      'welcome': 'स्नैबिट में आपका स्वागत है',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'आपका नाम क्या है?',
      'enter_your_name': 'अपना नाम दर्ज करें',
      'male': 'पुरुष',
      'female': 'महिला',
      'other': 'अन्य',
      'continue_text': 'जारी रखें',
      'register_terms_prefix': 'जारी रखने पर, आप स्नैबिट की शर्तों से सहमत हैं',
      'expert_safety':
          'ऑडियो का उपयोग करने वाली विशेषज्ञ सुरक्षा सुविधाओं सहित।',
      'youre_registered': 'आपका रजिस्ट्रेशन पूरा हो गया!',
      'search_area_address': 'क्षेत्र या पता खोजें',
      'move_pin': 'पिन को अपने सटीक स्थान पर ले जाएँ',
      'current_location': 'वर्तमान स्थान',
      'confirm_location': 'स्थान की पुष्टि करें',
      'fetching_address': 'पता प्राप्त किया जा रहा है…',
      'selected_location': 'चुना गया स्थान',
      'location_services_off': 'कृपया लोकेशन सेवा चालू करें',
      'location_permission_denied': 'लोकेशन की अनुमति आवश्यक है',
      'location_permission_forever': 'ऐप सेटिंग्स से लोकेशन की अनुमति दें',
      'location_fetch_failed': 'आपका स्थान प्राप्त नहीं हो सका',
      'something_went_wrong': 'कुछ गलत हुआ, कृपया पुनः प्रयास करें',
      'no_data_found': 'कोई डेटा नहीं मिला',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'इनाम पाने के लिए अपने दोस्तों को आमंत्रित करें',
      'refer_and_earn': 'रेफर करें और कमाएँ',
      'you_get': 'आपको मिलेगा',
      'they_get': 'उन्हें मिलेगा',
      'on_successful_referrals': 'सफल रेफरल पर',
      'after_first_booking': 'पहली बुकिंग के बाद',
      'how_it_works': 'यह कैसे काम करता है',
      'how_it_works_q': 'यह कैसे काम करता है?',
      'step_share': 'अपना रेफरल लिंक शेयर करें',
      'step_friend_gets': 'आपके दोस्त को पहली बुकिंग के बाद ₹50 मिलेंगे',
      'step_you_get': 'हर सफल रेफरल पर आपको ₹200 मिलेंगे',
      'invite_via_whatsapp': 'WhatsApp के ज़रिए आमंत्रित करें',
      'rewards_note': 'नोट: साझा किए गए डिवाइस या पते पर इनाम लागू नहीं होते।',
      'choose_a_friend': 'एक दोस्त चुनें',
      'search': 'खोजें',
      'all_contacts': 'सभी संपर्क',
      'send': 'भेजें',
      'contacts_permission_needed':
          'दोस्तों को आमंत्रित करने के लिए कॉन्टैक्ट्स की अनुमति दें',
      'allow_contacts': 'कॉन्टैक्ट्स की अनुमति दें',
      'no_contacts_found': 'कोई संपर्क नहीं मिला',
      'whatsapp_not_found': 'WhatsApp इंस्टॉल नहीं है',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'गिफ्ट हिस्ट्री',
      'no_invite_claimed': 'कोई आमंत्रण क्लेम नहीं किया गया',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'अभी तक कोई बुकिंग नहीं है।\nअपनी पहली बुकिंग करें',
      'book_now': 'अभी बुक करें',
      'view_all_bookings': 'सभी बुकिंग देखें',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'मेरा वॉलेट',
      'all_offers': 'सभी ऑफ़र',
      'no_active_offers': 'कोई सक्रिय ऑफ़र नहीं है',
      'view_offers': 'ऑफ़र देखें',
      'help_support': 'सहायता और सपोर्ट',
      'get_quick_help': 'जल्दी सहायता पाएँ',
      'manage_account': 'अकाउंट मैनेज करें',
      'saved_addresses': 'सहेजे गए पते',
      'app_version': 'ऐप वर्ज़न',
    },

    // Marathi
    'mr_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'भारताचे होम एक्सपर्ट्स',
      'enter_mobile_number': 'मोबाईल नंबर टाका',
      'proceed': 'पुढे जा',
      'terms_prefix': 'पुढे जाताना, मी स्वीकारतो/स्वीकारते',
      'terms_of_use': 'वापराच्या अटी',
      'privacy_policy': 'गोपनीयता धोरण',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ओटीपी टाका',
      'sent_to': 'पाठवला आहे',
      'resend_available_in': 'पुन्हा पाठवण्यासाठी उपलब्ध',
      'resend_otp': 'ओटीपी पुन्हा पाठवा',
      'verified': 'सत्यापित',
      'invalid_otp': 'अवैध ओटीपी, कृपया पुन्हा प्रयत्न करा',
      'welcome': 'स्नॅबिट मध्ये आपले स्वागत आहे',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'तुमचे नाव काय आहे?',
      'enter_your_name': 'तुमचे नाव टाका',
      'male': 'पुरुष',
      'female': 'स्त्री',
      'other': 'इतर',
      'continue_text': 'पुढे जा',
      'register_terms_prefix':
          'पुढे जाताना, तुम्ही स्नॅबिट च्या अटी मान्य करता',
      'expert_safety': 'ऑडिओ वापरणाऱ्या तज्ञ सुरक्षा वैशिष्ट्यांसह.',
      'youre_registered': 'तुमची नोंदणी पूर्ण झाली!',
      'search_area_address': 'परिसर किंवा पत्ता शोधा',
      'move_pin': 'पिन तुमच्या अचूक ठिकाणी हलवा',
      'current_location': 'सध्याचे स्थान',
      'confirm_location': 'स्थान निश्चित करा',
      'fetching_address': 'पत्ता मिळवत आहे…',
      'selected_location': 'निवडलेले स्थान',
      'location_services_off': 'कृपया लोकेशन सेवा सुरू करा',
      'location_permission_denied': 'लोकेशन परवानगी आवश्यक आहे',
      'location_permission_forever': 'ॲप सेटिंग्जमधून लोकेशन परवानगी द्या',
      'location_fetch_failed': 'तुमचे स्थान मिळू शकले नाही',
      'something_went_wrong': 'काहीतरी चूक झाली, कृपया पुन्हा प्रयत्न करा',
      'no_data_found': 'कोणताही डेटा आढळला नाही',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'बक्षिसे मिळवण्यासाठी तुमच्या मित्रांना आमंत्रित करा',
      'refer_and_earn': 'रेफर करा आणि कमवा',
      'you_get': 'तुम्हाला मिळतील',
      'they_get': 'त्यांना मिळतील',
      'on_successful_referrals': 'यशस्वी रेफरलवर',
      'after_first_booking': 'पहिल्या बुकिंगनंतर',
      'how_it_works': 'हे कसे कार्य करते',
      'how_it_works_q': 'हे कसे कार्य करते?',
      'step_share': 'तुमची रेफरल लिंक शेअर करा',
      'step_friend_gets': 'तुमच्या मित्राला पहिल्या बुकिंगनंतर ₹50 मिळतील',
      'step_you_get': 'प्रत्येक यशस्वी रेफरलवर तुम्हाला ₹200 मिळतील',
      'invite_via_whatsapp': 'WhatsApp द्वारे आमंत्रित करा',
      'rewards_note':
          'टीप: शेअर केलेल्या डिव्हाइस किंवा पत्त्यांसाठी बक्षिसे लागू होत नाहीत.',
      'choose_a_friend': 'मित्र निवडा',
      'search': 'शोधा',
      'all_contacts': 'सर्व संपर्क',
      'send': 'पाठवा',
      'contacts_permission_needed':
          'मित्रांना आमंत्रित करण्यासाठी संपर्कांची परवानगी द्या',
      'allow_contacts': 'संपर्कांची परवानगी द्या',
      'no_contacts_found': 'कोणताही संपर्क सापडला नाही',
      'whatsapp_not_found': 'WhatsApp इंस्टॉल केलेले नाही',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'गिफ्ट इतिहास',
      'no_invite_claimed': 'कोणतेही आमंत्रण स्वीकारलेले नाही',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'अद्याप कोणतेही बुकिंग नाही.\nतुमचे पहिले बुकिंग करा',
      'book_now': 'आता बुक करा',
      'view_all_bookings': 'सर्व बुकिंग पहा',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'माझे वॉलेट',
      'all_offers': 'सर्व ऑफर्स',
      'no_active_offers': 'कोणतीही सक्रिय ऑफर नाही',
      'view_offers': 'ऑफर्स पहा',
      'help_support': 'मदत आणि सपोर्ट',
      'get_quick_help': 'त्वरित मदत मिळवा',
      'manage_account': 'खाते व्यवस्थापित करा',
      'saved_addresses': 'जतन केलेले पत्ते',
      'app_version': 'ॲप आवृत्ती',
    },

    // Bengali
    'bn_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'ভারতের হোম এক্সপার্টরা',
      'enter_mobile_number': 'মোবাইল নম্বর লিখুন',
      'proceed': 'এগিয়ে যান',
      'terms_prefix': 'এগিয়ে যাওয়ার মাধ্যমে, আমি সম্মত হচ্ছি',
      'terms_of_use': 'ব্যবহারের শর্তাবলী',
      'privacy_policy': 'গোপনীয়তা নীতি',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ওটিপি লিখুন',
      'sent_to': 'পাঠানো হয়েছে',
      'resend_available_in': 'পুনরায় পাঠানো যাবে',
      'resend_otp': 'ওটিপি পুনরায় পাঠান',
      'verified': 'যাচাই করা হয়েছে',
      'invalid_otp': 'অবৈধ ওটিপি, অনুগ্রহ করে আবার চেষ্টা করুন',
      'welcome': 'স্ন্যাবিট-এ আপনাকে স্বাগতম',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'আপনার নাম কী?',
      'enter_your_name': 'আপনার নাম লিখুন',
      'male': 'পুরুষ',
      'female': 'মহিলা',
      'other': 'অন্যান্য',
      'continue_text': 'চালিয়ে যান',
      'register_terms_prefix':
          'চালিয়ে যাওয়ার মাধ্যমে, আপনি স্ন্যাবিট-এর শর্তাবলীতে সম্মত হচ্ছেন',
      'expert_safety': 'অডিও ব্যবহারকারী বিশেষজ্ঞ নিরাপত্তা বৈশিষ্ট্যসহ।',
      'youre_registered': 'আপনার নিবন্ধন সম্পন্ন হয়েছে!',
      'search_area_address': 'এলাকা বা ঠিকানা খুঁজুন',
      'move_pin': 'পিনটি আপনার সঠিক অবস্থানে সরান',
      'current_location': 'বর্তমান অবস্থান',
      'confirm_location': 'অবস্থান নিশ্চিত করুন',
      'fetching_address': 'ঠিকানা সংগ্রহ করা হচ্ছে…',
      'selected_location': 'নির্বাচিত অবস্থান',
      'location_services_off': 'অনুগ্রহ করে লোকেশন পরিষেবা চালু করুন',
      'location_permission_denied': 'লোকেশন অনুমতি প্রয়োজন',
      'location_permission_forever': 'অ্যাপ সেটিংস থেকে লোকেশন অনুমতি দিন',
      'location_fetch_failed': 'আপনার অবস্থান পাওয়া যায়নি',
      'something_went_wrong': 'কিছু ভুল হয়েছে, অনুগ্রহ করে আবার চেষ্টা করুন',
      'no_data_found': 'কোনো তথ্য পাওয়া যায়নি',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'পুরস্কার পেতে আপনার বন্ধুদের আমন্ত্রণ জানান',
      'refer_and_earn': 'রেফার করুন এবং উপার্জন করুন',
      'you_get': 'আপনি পাবেন',
      'they_get': 'তারা পাবে',
      'on_successful_referrals': 'সফল রেফারেলের জন্য',
      'after_first_booking': 'প্রথম বুকিংয়ের পরে',
      'how_it_works': 'এটি কীভাবে কাজ করে',
      'how_it_works_q': 'এটি কীভাবে কাজ করে?',
      'step_share': 'আপনার রেফারেল লিঙ্ক শেয়ার করুন',
      'step_friend_gets': 'আপনার বন্ধু প্রথম বুকিংয়ের পরে ₹50 পাবে',
      'step_you_get': 'প্রতিটি সফল রেফারেলের জন্য আপনি ₹200 পাবেন',
      'invite_via_whatsapp': 'WhatsApp-এর মাধ্যমে আমন্ত্রণ জানান',
      'rewards_note':
          'নোট: শেয়ার করা ডিভাইস বা ঠিকানার ক্ষেত্রে পুরস্কার প্রযোজ্য নয়।',
      'choose_a_friend': 'একজন বন্ধু বেছে নিন',
      'search': 'অনুসন্ধান করুন',
      'all_contacts': 'সমস্ত পরিচিতি',
      'send': 'পাঠান',
      'contacts_permission_needed':
          'বন্ধুদের আমন্ত্রণ জানাতে পরিচিতিগুলিতে অ্যাক্সেসের অনুমতি দিন',
      'allow_contacts': 'পরিচিতিতে অ্যাক্সেস দিন',
      'no_contacts_found': 'কোনো পরিচিতি পাওয়া যায়নি',
      'whatsapp_not_found': 'WhatsApp ইনস্টল করা নেই',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'উপহারের ইতিহাস',
      'no_invite_claimed': 'কোনো আমন্ত্রণ গ্রহণ করা হয়নি',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'এখনও কোনো বুকিং নেই।\nআপনার প্রথম বুকিং করুন',
      'book_now': 'এখনই বুক করুন',
      'view_all_bookings': 'সব বুকিং দেখুন',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'আমার ওয়ালেট',
      'all_offers': 'সব অফার',
      'no_active_offers': 'কোনো সক্রিয় অফার নেই',
      'view_offers': 'অফার দেখুন',
      'help_support': 'সাহায্য ও সাপোর্ট',
      'get_quick_help': 'দ্রুত সাহায্য পান',
      'manage_account': 'অ্যাকাউন্ট পরিচালনা করুন',
      'saved_addresses': 'সংরক্ষিত ঠিকানা',
      'app_version': 'অ্যাপের সংস্করণ',
    },

    // Tamil
    'ta_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'இந்தியாவின் வீட்டு நிபுணர்கள்',
      'enter_mobile_number': 'மொபைல் எண்ணை உள்ளிடவும்',
      'proceed': 'தொடரவும்',
      'terms_prefix': 'தொடர்வதன் மூலம், நான் ஏற்கிறேன்',
      'terms_of_use': 'பயன்பாட்டு விதிமுறைகள்',
      'privacy_policy': 'தனியுரிமைக் கொள்கை',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ஓடிபி உள்ளிடவும்',
      'sent_to': 'அனுப்பப்பட்டது',
      'resend_available_in': 'மீண்டும் அனுப்ப கிடைக்கும்',
      'resend_otp': 'ஓடிபி மீண்டும் அனுப்பவும்',
      'verified': 'சரிபார்க்கப்பட்டது',
      'invalid_otp': 'தவறான ஓடிபி, மீண்டும் முயற்சிக்கவும்',
      'welcome': 'ஸ்நாபிட்-க்கு உங்களை வரவேற்கிறோம்',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'உங்கள் பெயர் என்ன?',
      'enter_your_name': 'உங்கள் பெயரை உள்ளிடவும்',
      'male': 'ஆண்',
      'female': 'பெண்',
      'other': 'மற்றவை',
      'continue_text': 'தொடரவும்',
      'register_terms_prefix':
          'தொடர்வதன் மூலம், ஸ்நாபிட்-ன் விதிமுறைகளை ஏற்கிறீர்கள்',
      'expert_safety':
          'ஆடியோவைப் பயன்படுத்தும் நிபுணர் பாதுகாப்பு அம்சங்கள் உட்பட.',
      'youre_registered': 'உங்கள் பதிவு முடிந்தது!',
      'search_area_address': 'பகுதி அல்லது முகவரியைத் தேடுங்கள்',
      'move_pin': 'பின்னை உங்கள் சரியான இடத்திற்கு நகர்த்தவும்',
      'current_location': 'தற்போதைய இருப்பிடம்',
      'confirm_location': 'இருப்பிடத்தை உறுதிப்படுத்தவும்',
      'fetching_address': 'முகவரி பெறப்படுகிறது…',
      'selected_location': 'தேர்ந்தெடுக்கப்பட்ட இடம்',
      'location_services_off': 'தயவுசெய்து இருப்பிடச் சேவையை இயக்கவும்',
      'location_permission_denied': 'இருப்பிட அனுமதி தேவை',
      'location_permission_forever':
          'செயலி அமைப்புகளில் இருப்பிட அனுமதியை வழங்கவும்',
      'location_fetch_failed': 'உங்கள் இருப்பிடத்தைப் பெற முடியவில்லை',
      'something_went_wrong': 'ஏதோ தவறு ஏற்பட்டது, மீண்டும் முயற்சிக்கவும்',
      'no_data_found': 'தரவு எதுவும் கிடைக்கவில்லை',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'வெகுமதிகளைப் பெற உங்கள் நண்பர்களை அழைக்கவும்',
      'refer_and_earn': 'பரிந்துரைத்து சம்பாதிக்கவும்',
      'you_get': 'உங்களுக்குக் கிடைக்கும்',
      'they_get': 'அவர்களுக்குக் கிடைக்கும்',
      'on_successful_referrals': 'வெற்றிகரமான பரிந்துரைகளுக்கு',
      'after_first_booking': 'முதல் முன்பதிவுக்குப் பிறகு',
      'how_it_works': 'இது எவ்வாறு செயல்படுகிறது',
      'how_it_works_q': 'இது எவ்வாறு செயல்படுகிறது?',
      'step_share': 'உங்கள் பரிந்துரை இணைப்பைப் பகிரவும்',
      'step_friend_gets':
          'உங்கள் நண்பருக்கு முதல் முன்பதிவுக்குப் பிறகு ₹50 கிடைக்கும்',
      'step_you_get':
          'ஒவ்வொரு வெற்றிகரமான பரிந்துரைக்கும் உங்களுக்கு ₹200 கிடைக்கும்',
      'invite_via_whatsapp': 'WhatsApp மூலம் அழைக்கவும்',
      'rewards_note':
          'குறிப்பு: பகிரப்பட்ட சாதனங்கள் அல்லது முகவரிகளுக்கு வெகுமதிகள் பொருந்தாது.',
      'choose_a_friend': 'ஒரு நண்பரைத் தேர்ந்தெடுக்கவும்',
      'search': 'தேடவும்',
      'all_contacts': 'அனைத்து தொடர்புகள்',
      'send': 'அனுப்பவும்',
      'contacts_permission_needed':
          'உங்கள் நண்பர்களை அழைக்க தொடர்புகளுக்கான அணுகலை அனுமதிக்கவும்',
      'allow_contacts': 'தொடர்புகளுக்கான அணுகலை அனுமதிக்கவும்',
      'no_contacts_found': 'தொடர்புகள் எதுவும் இல்லை',
      'whatsapp_not_found': 'WhatsApp நிறுவப்படவில்லை',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'பரிசு வரலாறு',
      'no_invite_claimed': 'அழைப்பு எதுவும் பெறப்படவில்லை',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet':
          'இதுவரை முன்பதிவுகள் எதுவும் இல்லை.\nஉங்கள் முதல் முன்பதிவைச் செய்யுங்கள்',
      'book_now': 'இப்போதே முன்பதிவு செய்யுங்கள்',
      'view_all_bookings': 'அனைத்து முன்பதிவுகளையும் காண்க',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'எனது பணப்பை',
      'all_offers': 'அனைத்து சலுகைகள்',
      'no_active_offers': 'செயலில் உள்ள சலுகைகள் எதுவும் இல்லை',
      'view_offers': 'சலுகைகளைக் காண்க',
      'help_support': 'உதவி மற்றும் ஆதரவு',
      'get_quick_help': 'விரைவான உதவியைப் பெறுங்கள்',
      'manage_account': 'கணக்கை நிர்வகிக்கவும்',
      'saved_addresses': 'சேமிக்கப்பட்ட முகவரிகள்',
      'app_version': 'செயலியின் பதிப்பு',
    },

    // Telugu
    'te_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'భారతదేశపు హోమ్ నిపుణులు',
      'enter_mobile_number': 'మొబైల్ నంబర్ నమోదు చేయండి',
      'proceed': 'కొనసాగించండి',
      'terms_prefix': 'కొనసాగించడం ద్వారా, నేను అంగీకరిస్తున్నాను',
      'terms_of_use': 'వినియోగ నిబంధనలు',
      'privacy_policy': 'గోప్యతా విధానం',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ఓటీపీ నమోదు చేయండి',
      'sent_to': 'పంపబడింది',
      'resend_available_in': 'మళ్లీ పంపడానికి అందుబాటులో ఉంటుంది',
      'resend_otp': 'ఓటీపీ మళ్లీ పంపండి',
      'verified': 'ధృవీకరించబడింది',
      'invalid_otp': 'చెల్లని ఓటీపీ, దయచేసి మళ్లీ ప్రయత్నించండి',
      'welcome': 'స్నాబిట్ కు స్వాగతం',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'మీ పేరు ఏమిటి?',
      'enter_your_name': 'మీ పేరును నమోదు చేయండి',
      'male': 'పురుషుడు',
      'female': 'స్త్రీ',
      'other': 'ఇతరులు',
      'continue_text': 'కొనసాగించండి',
      'register_terms_prefix':
          'కొనసాగించడం ద్వారా, మీరు స్నాబిట్ నిబంధనలను అంగీకరిస్తున్నారు',
      'expert_safety': 'ఆడియోను ఉపయోగించే నిపుణుల భద్రతా ఫీచర్లతో సహా.',
      'youre_registered': 'మీ నమోదు పూర్తయింది!',
      'search_area_address': 'ప్రాంతం లేదా చిరునామాను వెతకండి',
      'move_pin': 'పిన్‌ను మీ ఖచ్చితమైన స్థానానికి తరలించండి',
      'current_location': 'ప్రస్తుత స్థానం',
      'confirm_location': 'స్థానాన్ని నిర్ధారించండి',
      'fetching_address': 'చిరునామా పొందుతోంది…',
      'selected_location': 'ఎంచుకున్న స్థానం',
      'location_services_off': 'దయచేసి లొకేషన్ సేవలను ఆన్ చేయండి',
      'location_permission_denied': 'లొకేషన్ అనుమతి అవసరం',
      'location_permission_forever':
          'యాప్ సెట్టింగ్‌లలో లొకేషన్ అనుమతిని ఇవ్వండి',
      'location_fetch_failed': 'మీ స్థానాన్ని పొందలేకపోయాము',
      'something_went_wrong': 'ఏదో తప్పు జరిగింది, దయచేసి మళ్లీ ప్రయత్నించండి',
      'no_data_found': 'డేటా ఏదీ కనుగొనబడలేదు',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'రివార్డులు పొందడానికి మీ స్నేహితులను ఆహ్వానించండి',
      'refer_and_earn': 'రిఫర్ చేసి సంపాదించండి',
      'you_get': 'మీకు లభిస్తుంది',
      'they_get': 'వారికి లభిస్తుంది',
      'on_successful_referrals': 'విజయవంతమైన రిఫరల్స్‌పై',
      'after_first_booking': 'మొదటి బుకింగ్ తర్వాత',
      'how_it_works': 'ఇది ఎలా పనిచేస్తుంది',
      'how_it_works_q': 'ఇది ఎలా పనిచేస్తుంది?',
      'step_share': 'మీ రిఫరల్ లింక్‌ను షేర్ చేయండి',
      'step_friend_gets': 'మీ స్నేహితుడికి మొదటి బుకింగ్ తర్వాత ₹50 లభిస్తుంది',
      'step_you_get': 'ప్రతి విజయవంతమైన రిఫరల్‌కు మీకు ₹200 లభిస్తుంది',
      'invite_via_whatsapp': 'WhatsApp ద్వారా ఆహ్వానించండి',
      'rewards_note':
          'గమనిక: షేర్ చేసిన పరికరాలు లేదా చిరునామాలకు రివార్డులు వర్తించవు.',
      'choose_a_friend': 'ఒక స్నేహితుడిని ఎంచుకోండి',
      'search': 'వెతకండి',
      'all_contacts': 'అన్ని కాంటాక్ట్‌లు',
      'send': 'పంపండి',
      'contacts_permission_needed':
          'మీ స్నేహితులను ఆహ్వానించడానికి కాంటాక్ట్‌ల యాక్సెస్‌ను అనుమతించండి',
      'allow_contacts': 'కాంటాక్ట్‌ల యాక్సెస్‌ను అనుమతించండి',
      'no_contacts_found': 'కాంటాక్ట్‌లు ఏవీ కనుగొనబడలేదు',
      'whatsapp_not_found': 'WhatsApp ఇన్‌స్టాల్ చేయబడలేదు',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'బహుమతుల చరిత్ర',
      'no_invite_claimed': 'ఆహ్వానం ఏదీ క్లెయిమ్ చేయబడలేదు',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'ఇంకా బుకింగ్‌లు లేవు.\nమీ మొదటి బుకింగ్ చేయండి',
      'book_now': 'ఇప్పుడే బుక్ చేయండి',
      'view_all_bookings': 'అన్ని బుకింగ్‌లను చూడండి',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'నా వాలెట్',
      'all_offers': 'అన్ని ఆఫర్లు',
      'no_active_offers': 'ప్రస్తుతం యాక్టివ్ ఆఫర్లు లేవు',
      'view_offers': 'ఆఫర్లను చూడండి',
      'help_support': 'సహాయం మరియు మద్దతు',
      'get_quick_help': 'త్వరిత సహాయం పొందండి',
      'manage_account': 'ఖాతాను నిర్వహించండి',
      'saved_addresses': 'సేవ్ చేసిన చిరునామాలు',
      'app_version': 'యాప్ వెర్షన్',
    },

    // Kannada
    'kn_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'ಭಾರತದ ಹೋಮ್ ತಜ್ಞರು',
      'enter_mobile_number': 'ಮೊಬೈಲ್ ಸಂಖ್ಯೆಯನ್ನು ನಮೂದಿಸಿ',
      'proceed': 'ಮುಂದುವರಿಯಿರಿ',
      'terms_prefix': 'ಮುಂದುವರಿಯುವ ಮೂಲಕ, ನಾನು ಒಪ್ಪುತ್ತೇನೆ',
      'terms_of_use': 'ಬಳಕೆಯ ನಿಯಮಗಳು',
      'privacy_policy': 'ಗೌಪ್ಯತಾ ನೀತಿ',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ಒಟಿಪಿ ನಮೂದಿಸಿ',
      'sent_to': 'ಕಳುಹಿಸಲಾಗಿದೆ',
      'resend_available_in': 'ಮತ್ತೆ ಕಳುಹಿಸಲು ಲಭ್ಯವಿದೆ',
      'resend_otp': 'ಒಟಿಪಿ ಮತ್ತೆ ಕಳುಹಿಸಿ',
      'verified': 'ಪರಿಶೀಲಿಸಲಾಗಿದೆ',
      'invalid_otp': 'ಅಮಾನ್ಯ ಒಟಿಪಿ, ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ',
      'welcome': 'ಸ್ನಾಬಿಟ್ ಗೆ ಸುಸ್ವಾಗತ',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'ನಿಮ್ಮ ಹೆಸರೇನು?',
      'enter_your_name': 'ನಿಮ್ಮ ಹೆಸರನ್ನು ನಮೂದಿಸಿ',
      'male': 'ಪುರುಷ',
      'female': 'ಮಹಿಳೆ',
      'other': 'ಇತರೆ',
      'continue_text': 'ಮುಂದುವರಿಯಿರಿ',
      'register_terms_prefix':
          'ಮುಂದುವರಿಯುವ ಮೂಲಕ, ನೀವು ಸ್ನಾಬಿಟ್ ನಿಯಮಗಳನ್ನು ಒಪ್ಪುತ್ತೀರಿ',
      'expert_safety': 'ಆಡಿಯೋ ಬಳಸುವ ತಜ್ಞರ ಸುರಕ್ಷತಾ ವೈಶಿಷ್ಟ್ಯಗಳನ್ನು ಒಳಗೊಂಡಂತೆ.',
      'youre_registered': 'ನಿಮ್ಮ ನೋಂದಣಿ ಪೂರ್ಣಗೊಂಡಿದೆ!',
      'search_area_address': 'ಪ್ರದೇಶ ಅಥವಾ ವಿಳಾಸವನ್ನು ಹುಡುಕಿ',
      'move_pin': 'ಪಿನ್ ಅನ್ನು ನಿಮ್ಮ ನಿಖರ ಸ್ಥಳಕ್ಕೆ ಸರಿಸಿ',
      'current_location': 'ಪ್ರಸ್ತುತ ಸ್ಥಳ',
      'confirm_location': 'ಸ್ಥಳವನ್ನು ದೃಢೀಕರಿಸಿ',
      'fetching_address': 'ವಿಳಾಸವನ್ನು ಪಡೆಯಲಾಗುತ್ತಿದೆ…',
      'selected_location': 'ಆಯ್ಕೆ ಮಾಡಿದ ಸ್ಥಳ',
      'location_services_off': 'ದಯವಿಟ್ಟು ಸ್ಥಳ ಸೇವೆಗಳನ್ನು ಆನ್ ಮಾಡಿ',
      'location_permission_denied': 'ಸ್ಥಳ ಅನುಮತಿ ಅಗತ್ಯವಿದೆ',
      'location_permission_forever':
          'ಆ್ಯಪ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಸ್ಥಳ ಅನುಮತಿಯನ್ನು ನೀಡಿ',
      'location_fetch_failed': 'ನಿಮ್ಮ ಸ್ಥಳವನ್ನು ಪಡೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ',
      'something_went_wrong': 'ಏನೋ ತಪ್ಪಾಗಿದೆ, ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ',
      'no_data_found': 'ಯಾವುದೇ ಡೇಟಾ ಕಂಡುಬಂದಿಲ್ಲ',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'ಬಹುಮಾನಗಳನ್ನು ಪಡೆಯಲು ನಿಮ್ಮ ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಿ',
      'refer_and_earn': 'ರೆಫರ್ ಮಾಡಿ ಮತ್ತು ಗಳಿಸಿ',
      'you_get': 'ನಿಮಗೆ ಸಿಗುತ್ತದೆ',
      'they_get': 'ಅವರಿಗೆ ಸಿಗುತ್ತದೆ',
      'on_successful_referrals': 'ಯಶಸ್ವಿ ರೆಫರಲ್‌ಗಳಿಗೆ',
      'after_first_booking': 'ಮೊದಲ ಬುಕಿಂಗ್ ನಂತರ',
      'how_it_works': 'ಇದು ಹೇಗೆ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ',
      'how_it_works_q': 'ಇದು ಹೇಗೆ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ?',
      'step_share': 'ನಿಮ್ಮ ರೆಫರಲ್ ಲಿಂಕ್ ಹಂಚಿಕೊಳ್ಳಿ',
      'step_friend_gets': 'ನಿಮ್ಮ ಸ್ನೇಹಿತರಿಗೆ ಮೊದಲ ಬುಕಿಂಗ್ ನಂತರ ₹50 ಸಿಗುತ್ತದೆ',
      'step_you_get': 'ಪ್ರತಿ ಯಶಸ್ವಿ ರೆಫರಲ್‌ಗೆ ನಿಮಗೆ ₹200 ಸಿಗುತ್ತದೆ',
      'invite_via_whatsapp': 'WhatsApp ಮೂಲಕ ಆಹ್ವಾನಿಸಿ',
      'rewards_note':
          'ಗಮನಿಸಿ: ಹಂಚಿಕೊಂಡ ಸಾಧನಗಳು ಅಥವಾ ವಿಳಾಸಗಳಿಗೆ ಬಹುಮಾನಗಳು ಅನ್ವಯಿಸುವುದಿಲ್ಲ.',
      'choose_a_friend': 'ಸ್ನೇಹಿತರನ್ನು ಆಯ್ಕೆಮಾಡಿ',
      'search': 'ಹುಡುಕಿ',
      'all_contacts': 'ಎಲ್ಲಾ ಸಂಪರ್ಕಗಳು',
      'send': 'ಕಳುಹಿಸಿ',
      'contacts_permission_needed':
          'ಸ್ನೇಹಿತರನ್ನು ಆಹ್ವಾನಿಸಲು ಸಂಪರ್ಕಗಳ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ',
      'allow_contacts': 'ಸಂಪರ್ಕಗಳ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ',
      'no_contacts_found': 'ಯಾವುದೇ ಸಂಪರ್ಕಗಳು ಕಂಡುಬಂದಿಲ್ಲ',
      'whatsapp_not_found': 'WhatsApp ಸ್ಥಾಪಿಸಲಾಗಿಲ್ಲ',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'ಉಡುಗೊರೆಗಳ ಇತಿಹಾಸ',
      'no_invite_claimed': 'ಯಾವುದೇ ಆಹ್ವಾನವನ್ನು ಸ್ವೀಕರಿಸಲಾಗಿಲ್ಲ',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet':
          'ಇನ್ನೂ ಯಾವುದೇ ಬುಕಿಂಗ್‌ಗಳಿಲ್ಲ.\nನಿಮ್ಮ ಮೊದಲ ಬುಕಿಂಗ್ ಮಾಡಿ',
      'book_now': 'ಈಗಲೇ ಬುಕ್ ಮಾಡಿ',
      'view_all_bookings': 'ಎಲ್ಲಾ ಬುಕಿಂಗ್‌ಗಳನ್ನು ವೀಕ್ಷಿಸಿ',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'ನನ್ನ ವಾಲೆಟ್',
      'all_offers': 'ಎಲ್ಲಾ ಆಫರ್‌ಗಳು',
      'no_active_offers': 'ಯಾವುದೇ ಸಕ್ರಿಯ ಆಫರ್‌ಗಳಿಲ್ಲ',
      'view_offers': 'ಆಫರ್‌ಗಳನ್ನು ವೀಕ್ಷಿಸಿ',
      'help_support': 'ಸಹಾಯ ಮತ್ತು ಬೆಂಬಲ',
      'get_quick_help': 'ತ್ವರಿತ ಸಹಾಯ ಪಡೆಯಿರಿ',
      'manage_account': 'ಖಾತೆಯನ್ನು ನಿರ್ವಹಿಸಿ',
      'saved_addresses': 'ಉಳಿಸಿದ ವಿಳಾಸಗಳು',
      'app_version': 'ಆ್ಯಪ್ ಆವೃತ್ತಿ',
    },

    // Malayalam
    'ml_IN': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'ഇന്ത്യയിലെ ഹോം വിദഗ്ധർ',
      'enter_mobile_number': 'മൊബൈൽ നമ്പർ നൽകുക',
      'proceed': 'തുടരുക',
      'terms_prefix': 'തുടരുന്നതിലൂടെ, ഞാൻ അംഗീകരിക്കുന്നു',
      'terms_of_use': 'ഉപയോഗ നിബന്ധനകൾ',
      'privacy_policy': 'സ്വകാര്യതാ നയം',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ഒടിപി നൽകുക',
      'sent_to': 'അയച്ചിരിക്കുന്നു',
      'resend_available_in': 'വീണ്ടും അയയ്ക്കാൻ ലഭ്യമാകും',
      'resend_otp': 'ഒടിപി വീണ്ടും അയയ്ക്കുക',
      'verified': 'സ്ഥിരീകരിച്ചു',
      'invalid_otp': 'അസാധുവായ ഒടിപി, ദയവായി വീണ്ടും ശ്രമിക്കുക',
      'welcome': 'സ്നാബിറ്റ്-ലേക്ക് സ്വാഗതം',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'നിങ്ങളുടെ പേര് എന്താണ്?',
      'enter_your_name': 'നിങ്ങളുടെ പേര് നൽകുക',
      'male': 'പുരുഷൻ',
      'female': 'സ്ത്രീ',
      'other': 'മറ്റുള്ളവ',
      'continue_text': 'തുടരുക',
      'register_terms_prefix':
          'തുടരുന്നതിലൂടെ, നിങ്ങൾ സ്നാബിറ്റ്-ന്റെ നിബന്ധനകൾ അംഗീകരിക്കുന്നു',
      'expert_safety': 'ഓഡിയോ ഉപയോഗിക്കുന്ന വിദഗ്ധ സുരക്ഷാ സവിശേഷതകൾ ഉൾപ്പെടെ.',
      'youre_registered': 'നിങ്ങളുടെ രജിസ്ട്രേഷൻ പൂർത്തിയായി!',
      'search_area_address': 'പ്രദേശമോ വിലാസമോ തിരയുക',
      'move_pin': 'പിൻ നിങ്ങളുടെ കൃത്യമായ സ്ഥാനത്തേക്ക് നീക്കുക',
      'current_location': 'നിലവിലെ സ്ഥാനം',
      'confirm_location': 'സ്ഥാനം സ്ഥിരീകരിക്കുക',
      'fetching_address': 'വിലാസം ലഭ്യമാക്കുന്നു…',
      'selected_location': 'തിരഞ്ഞെടുത്ത സ്ഥാനം',
      'location_services_off': 'ദയവായി ലൊക്കേഷൻ സേവനം ഓണാക്കുക',
      'location_permission_denied': 'ലൊക്കേഷൻ അനുമതി ആവശ്യമാണ്',
      'location_permission_forever':
          'ആപ്പ് സെറ്റിംഗ്സിൽ നിന്ന് ലൊക്കേഷൻ അനുമതി നൽകുക',
      'location_fetch_failed': 'നിങ്ങളുടെ സ്ഥാനം കണ്ടെത്താനായില്ല',
      'something_went_wrong':
          'എന്തോ തെറ്റ് സംഭവിച്ചു, ദയവായി വീണ്ടും ശ്രമിക്കുക',
      'no_data_found': 'ഡാറ്റയൊന്നും കണ്ടെത്തിയില്ല',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'റിവാർഡുകൾ ലഭിക്കാൻ നിങ്ങളുടെ സുഹൃത്തുക്കളെ ക്ഷണിക്കുക',
      'refer_and_earn': 'റഫർ ചെയ്ത് നേടൂ',
      'you_get': 'നിങ്ങൾക്ക് ലഭിക്കും',
      'they_get': 'അവർക്ക് ലഭിക്കും',
      'on_successful_referrals': 'വിജയകരമായ റഫറലുകൾക്ക്',
      'after_first_booking': 'ആദ്യ ബുക്കിംഗിന് ശേഷം',
      'how_it_works': 'ഇത് എങ്ങനെ പ്രവർത്തിക്കുന്നു',
      'how_it_works_q': 'ഇത് എങ്ങനെ പ്രവർത്തിക്കുന്നു?',
      'step_share': 'നിങ്ങളുടെ റഫറൽ ലിങ്ക് പങ്കിടുക',
      'step_friend_gets':
          'നിങ്ങളുടെ സുഹൃത്തിന് ആദ്യ ബുക്കിംഗിന് ശേഷം ₹50 ലഭിക്കും',
      'step_you_get': 'ഓരോ വിജയകരമായ റഫറലിനും നിങ്ങൾക്ക് ₹200 ലഭിക്കും',
      'invite_via_whatsapp': 'WhatsApp വഴി ക്ഷണിക്കുക',
      'rewards_note':
          'കുറിപ്പ്: പങ്കിട്ട ഉപകരണങ്ങൾക്കോ വിലാസങ്ങൾക്കോ റിവാർഡുകൾ ബാധകമല്ല.',
      'choose_a_friend': 'ഒരു സുഹൃത്തിനെ തിരഞ്ഞെടുക്കുക',
      'search': 'തിരയുക',
      'all_contacts': 'എല്ലാ കോൺടാക്റ്റുകളും',
      'send': 'അയയ്ക്കുക',
      'contacts_permission_needed':
          'സുഹൃത്തുക്കളെ ക്ഷണിക്കാൻ കോൺടാക്റ്റ് ആക്‌സസ് അനുവദിക്കുക',
      'allow_contacts': 'കോൺടാക്റ്റ് ആക്‌സസ് അനുവദിക്കുക',
      'no_contacts_found': 'കോൺടാക്റ്റുകളൊന്നും കണ്ടെത്തിയില്ല',
      'whatsapp_not_found': 'WhatsApp ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'സമ്മാന ചരിത്രം',
      'no_invite_claimed': 'ക്ഷണം ഒന്നും സ്വീകരിച്ചിട്ടില്ല',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet':
          'ഇതുവരെ ബുക്കിംഗുകളൊന്നുമില്ല.\nനിങ്ങളുടെ ആദ്യ ബുക്കിംഗ് നടത്തൂ',
      'book_now': 'ഇപ്പോൾ ബുക്ക് ചെയ്യുക',
      'view_all_bookings': 'എല്ലാ ബുക്കിംഗുകളും കാണുക',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'എന്റെ വാലറ്റ്',
      'all_offers': 'എല്ലാ ഓഫറുകളും',
      'no_active_offers': 'സജീവമായ ഓഫറുകളൊന്നുമില്ല',
      'view_offers': 'ഓഫറുകൾ കാണുക',
      'help_support': 'സഹായവും പിന്തുണയും',
      'get_quick_help': 'വേഗത്തിലുള്ള സഹായം നേടുക',
      'manage_account': 'അക്കൗണ്ട് നിയന്ത്രിക്കുക',
      'saved_addresses': 'സംരക്ഷിച്ച വിലാസങ്ങൾ',
      'app_version': 'ആപ്പ് പതിപ്പ്',
    },

    // Punjabi
    'pa_IN': {
      // =============================================================
      // LOGIN
      // ==============================================================
      'tagline': 'ਭਾਰਤ ਦੇ ਹੋਮ ਮਾਹਿਰ',
      'enter_mobile_number': 'ਮੋਬਾਈਲ ਨੰਬਰ ਦਰਜ ਕਰੋ',
      'proceed': 'ਅੱਗੇ ਵਧੋ',
      'terms_prefix': 'ਅੱਗੇ ਵਧਣ ਨਾਲ, ਮੈਂ ਸਵੀਕਾਰ ਕਰਦਾ/ਕਰਦੀ ਹਾਂ',
      'terms_of_use': 'ਵਰਤੋਂ ਦੀਆਂ ਸ਼ਰਤਾਂ',
      'privacy_policy': 'ਪਰਦੇਦਾਰੀ ਨੀਤੀ',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'ਓਟੀਪੀ ਦਰਜ ਕਰੋ',
      'sent_to': 'ਭੇਜਿਆ ਗਿਆ',
      'resend_available_in': 'ਦੁਬਾਰਾ ਭੇਜਣ ਲਈ ਉਪਲਬਧ',
      'resend_otp': 'ਓਟੀਪੀ ਦੁਬਾਰਾ ਭੇਜੋ',
      'verified': 'ਤਸਦੀਕ ਹੋ ਗਈ',
      'invalid_otp': 'ਗਲਤ ਓਟੀਪੀ, ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
      'welcome': 'ਸਨੈਬਿਟ ਵਿੱਚ ਤੁਹਾਡਾ ਸਵਾਗਤ ਹੈ',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'ਤੁਹਾਡਾ ਨਾਮ ਕੀ ਹੈ?',
      'enter_your_name': 'ਆਪਣਾ ਨਾਮ ਦਰਜ ਕਰੋ',
      'male': 'ਮਰਦ',
      'female': 'ਔਰਤ',
      'other': 'ਹੋਰ',
      'continue_text': 'ਜਾਰੀ ਰੱਖੋ',
      'register_terms_prefix':
          'ਅੱਗੇ ਵਧਣ ਨਾਲ, ਤੁਸੀਂ ਸਨੈਬਿਟ ਦੀਆਂ ਸ਼ਰਤਾਂ ਨਾਲ ਸਹਿਮਤ ਹੋ',
      'expert_safety':
          'ਆਡੀਓ ਦੀ ਵਰਤੋਂ ਕਰਨ ਵਾਲੀਆਂ ਮਾਹਿਰ ਸੁਰੱਖਿਆ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਸਮੇਤ।',
      'youre_registered': 'ਤੁਹਾਡੀ ਰਜਿਸਟ੍ਰੇਸ਼ਨ ਪੂਰੀ ਹੋ ਗਈ ਹੈ!',
      'search_area_address': 'ਇਲਾਕਾ ਜਾਂ ਪਤਾ ਖੋਜੋ',
      'move_pin': 'ਪਿੰਨ ਨੂੰ ਆਪਣੇ ਸਹੀ ਸਥਾਨ ਤੇ ਲੈ ਜਾਓ',
      'current_location': 'ਮੌਜੂਦਾ ਸਥਾਨ',
      'confirm_location': 'ਸਥਾਨ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ',
      'fetching_address': 'ਪਤਾ ਪ੍ਰਾਪਤ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ…',
      'selected_location': 'ਚੁਣਿਆ ਗਿਆ ਸਥਾਨ',
      'location_services_off': 'ਕਿਰਪਾ ਕਰਕੇ ਲੋਕੇਸ਼ਨ ਸੇਵਾ ਚਾਲੂ ਕਰੋ',
      'location_permission_denied': 'ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਲੋੜੀਂਦੀ ਹੈ',
      'location_permission_forever': 'ਐਪ ਸੈਟਿੰਗਾਂ ਵਿੱਚੋਂ ਲੋਕੇਸ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
      'location_fetch_failed': 'ਤੁਹਾਡਾ ਸਥਾਨ ਪ੍ਰਾਪਤ ਨਹੀਂ ਹੋ ਸਕਿਆ',
      'something_went_wrong': 'ਕੁਝ ਗਲਤ ਹੋ ਗਿਆ, ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
      'no_data_found': 'ਕੋਈ ਡਾਟਾ ਨਹੀਂ ਮਿਲਿਆ',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards': 'ਇਨਾਮ ਪ੍ਰਾਪਤ ਕਰਨ ਲਈ ਆਪਣੇ ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਾ ਦਿਓ',
      'refer_and_earn': 'ਰੈਫਰ ਕਰੋ ਅਤੇ ਕਮਾਓ',
      'you_get': 'ਤੁਹਾਨੂੰ ਮਿਲੇਗਾ',
      'they_get': 'ਉਨ੍ਹਾਂ ਨੂੰ ਮਿਲੇਗਾ',
      'on_successful_referrals': 'ਸਫਲ ਰੈਫਰਲਾਂ ਤੇ',
      'after_first_booking': 'ਪਹਿਲੀ ਬੁਕਿੰਗ ਤੋਂ ਬਾਅਦ',
      'how_it_works': 'ਇਹ ਕਿਵੇਂ ਕੰਮ ਕਰਦਾ ਹੈ',
      'how_it_works_q': 'ਇਹ ਕਿਵੇਂ ਕੰਮ ਕਰਦਾ ਹੈ?',
      'step_share': 'ਆਪਣਾ ਰੈਫਰਲ ਲਿੰਕ ਸਾਂਝਾ ਕਰੋ',
      'step_friend_gets': 'ਤੁਹਾਡੇ ਦੋਸਤ ਨੂੰ ਪਹਿਲੀ ਬੁਕਿੰਗ ਤੋਂ ਬਾਅਦ ₹50 ਮਿਲਣਗੇ',
      'step_you_get': 'ਹਰ ਸਫਲ ਰੈਫਰਲ ਲਈ ਤੁਹਾਨੂੰ ₹200 ਮਿਲਣਗੇ',
      'invite_via_whatsapp': 'WhatsApp ਰਾਹੀਂ ਸੱਦਾ ਦਿਓ',
      'rewards_note':
          'ਨੋਟ: ਸਾਂਝੇ ਕੀਤੇ ਡਿਵਾਈਸਾਂ ਜਾਂ ਪਤਿਆਂ ਲਈ ਇਨਾਮ ਲਾਗੂ ਨਹੀਂ ਹੁੰਦੇ।',
      'choose_a_friend': 'ਇੱਕ ਦੋਸਤ ਚੁਣੋ',
      'search': 'ਖੋਜੋ',
      'all_contacts': 'ਸਾਰੇ ਸੰਪਰਕ',
      'send': 'ਭੇਜੋ',
      'contacts_permission_needed':
          'ਦੋਸਤਾਂ ਨੂੰ ਸੱਦਾ ਦੇਣ ਲਈ ਸੰਪਰਕਾਂ ਦੀ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
      'allow_contacts': 'ਸੰਪਰਕਾਂ ਦੀ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
      'no_contacts_found': 'ਕੋਈ ਸੰਪਰਕ ਨਹੀਂ ਮਿਲਿਆ',
      'whatsapp_not_found': 'WhatsApp ਇੰਸਟਾਲ ਨਹੀਂ ਹੈ',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'ਤੋਹਫ਼ਿਆਂ ਦਾ ਇਤਿਹਾਸ',
      'no_invite_claimed': 'ਕੋਈ ਸੱਦਾ ਸਵੀਕਾਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'ਹਾਲੇ ਕੋਈ ਬੁਕਿੰਗ ਨਹੀਂ ਹੈ।\nਆਪਣੀ ਪਹਿਲੀ ਬੁਕਿੰਗ ਕਰੋ',
      'book_now': 'ਹੁਣੇ ਬੁੱਕ ਕਰੋ',
      'view_all_bookings': 'ਸਾਰੀਆਂ ਬੁਕਿੰਗਾਂ ਵੇਖੋ',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'ਮੇਰਾ ਵਾਲਿਟ',
      'all_offers': 'ਸਾਰੀਆਂ ਆਫ਼ਰਾਂ',
      'no_active_offers': 'ਕੋਈ ਸਰਗਰਮ ਆਫ਼ਰ ਨਹੀਂ ਹੈ',
      'view_offers': 'ਆਫ਼ਰਾਂ ਵੇਖੋ',
      'help_support': 'ਮਦਦ ਅਤੇ ਸਹਾਇਤਾ',
      'get_quick_help': 'ਤੁਰੰਤ ਮਦਦ ਪ੍ਰਾਪਤ ਕਰੋ',
      'manage_account': 'ਖਾਤਾ ਪ੍ਰਬੰਧਿਤ ਕਰੋ',
      'saved_addresses': 'ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਪਤੇ',
      'app_version': 'ਐਪ ਵਰਜਨ',
    },

    // Urdu
    'ur_PK': {
      // =============================================================
      // LOGIN
      // =============================================================
      'tagline': 'بھارت کے ہوم ماہرین',
      'enter_mobile_number': 'موبائل نمبر درج کریں',
      'proceed': 'آگے بڑھیں',
      'terms_prefix': 'آگے بڑھنے سے، میں قبول کرتا/کرتی ہوں',
      'terms_of_use': 'استعمال کی شرائط',
      'privacy_policy': 'رازداری کی پالیسی',

      // =============================================================
      // OTP / VERIFY
      // =============================================================
      'enter_otp': 'او ٹی پی درج کریں',
      'sent_to': 'بھیجا گیا',
      'resend_available_in': 'دوبارہ بھیجنے کے لیے دستیاب',
      'resend_otp': 'او ٹی پی دوبارہ بھیجیں',
      'verified': 'تصدیق شدہ',
      'invalid_otp': 'غلط او ٹی پی، براہ کرم دوبارہ کوشش کریں',
      'welcome': 'سنیبٹ میں خوش آمدید',

      // =============================================================
      // REGISTRATION
      // =============================================================
      'whats_your_name': 'آپ کا نام کیا ہے؟',
      'enter_your_name': 'اپنا نام درج کریں',
      'male': 'مرد',
      'female': 'عورت',
      'other': 'دیگر',
      'continue_text': 'جاری رکھیں',
      'register_terms_prefix':
          'جاری رکھنے سے، آپ سنیبٹ کی شرائط سے اتفاق کرتے ہیں',
      'expert_safety': 'آڈیو استعمال کرنے والی ماہر حفاظتی خصوصیات سمیت۔',
      'youre_registered': 'آپ کی رجسٹریشن مکمل ہو گئی!',
      'search_area_address': 'علاقہ یا پتہ تلاش کریں',
      'move_pin': 'پن کو اپنے درست مقام پر منتقل کریں',
      'current_location': 'موجودہ مقام',
      'confirm_location': 'مقام کی تصدیق کریں',
      'fetching_address': 'پتہ حاصل کیا جا رہا ہے…',
      'selected_location': 'منتخب کردہ مقام',
      'location_services_off': 'براہ کرم لوکیشن سروس آن کریں',
      'location_permission_denied': 'لوکیشن کی اجازت ضروری ہے',
      'location_permission_forever': 'ایپ کی سیٹنگز سے لوکیشن کی اجازت دیں',
      'location_fetch_failed': 'آپ کا مقام حاصل نہیں ہو سکا',
      'something_went_wrong': 'کچھ غلط ہو گیا، براہ کرم دوبارہ کوشش کریں',
      'no_data_found': 'کوئی ڈیٹا نہیں ملا',

      // =============================================================
      // REFER AND EARN SCREEN
      // =============================================================
      'invite_friends_rewards':
          'انعامات حاصل کرنے کے لیے اپنے دوستوں کو مدعو کریں',
      'refer_and_earn': 'ریفر کریں اور کمائیں',
      'you_get': 'آپ کو ملیں گے',
      'they_get': 'انہیں ملیں گے',
      'on_successful_referrals': 'کامیاب ریفرلز پر',
      'after_first_booking': 'پہلی بکنگ کے بعد',
      'how_it_works': 'یہ کیسے کام کرتا ہے',
      'how_it_works_q': 'یہ کیسے کام کرتا ہے؟',
      'step_share': 'اپنا ریفرل لنک شیئر کریں',
      'step_friend_gets': 'آپ کے دوست کو پہلی بکنگ کے بعد ₹50 ملیں گے',
      'step_you_get': 'ہر کامیاب ریفرل پر آپ کو ₹200 ملیں گے',
      'invite_via_whatsapp': 'WhatsApp کے ذریعے مدعو کریں',
      'rewards_note': 'نوٹ: مشترکہ ڈیوائسز یا پتے پر انعامات لاگو نہیں ہوتے۔',
      'choose_a_friend': 'ایک دوست منتخب کریں',
      'search': 'تلاش کریں',
      'all_contacts': 'تمام رابطے',
      'send': 'بھیجیں',
      'contacts_permission_needed':
          'دوستوں کو مدعو کرنے کے لیے رابطوں تک رسائی کی اجازت دیں',
      'allow_contacts': 'رابطوں تک رسائی کی اجازت دیں',
      'no_contacts_found': 'کوئی رابطہ نہیں ملا',
      'whatsapp_not_found': 'WhatsApp انسٹال نہیں ہے',

      // =============================================================
      // GIFT HISTORY SCREEN
      // =============================================================
      'gift_history': 'تحائف کی تاریخ',
      'no_invite_claimed': 'کوئی دعوت قبول نہیں کی گئی',

      // =============================================================
      // MY BOOKINGS SCREEN
      // =============================================================
      'no_bookings_yet': 'ابھی تک کوئی بکنگ نہیں ہے۔\nاپنی پہلی بکنگ کریں',
      'book_now': 'ابھی بک کریں',
      'view_all_bookings': 'تمام بکنگز دیکھیں',

      // =============================================================
      // PROFILE SCREEN
      // =============================================================
      'my_wallet': 'میرا والیٹ',
      'all_offers': 'تمام آفرز',
      'no_active_offers': 'کوئی فعال آفر موجود نہیں',
      'view_offers': 'آفرز دیکھیں',
      'help_support': 'مدد اور سپورٹ',
      'get_quick_help': 'فوری مدد حاصل کریں',
      'manage_account': 'اکاؤنٹ مینیج کریں',
      'saved_addresses': 'محفوظ کردہ پتے',
      'app_version': 'ایپ ورژن',
    },
  };
}
