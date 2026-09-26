import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:sih_app/l10n/language_provider.dart';

class VoiceNavigationService extends ChangeNotifier {
  VoiceNavigationService._();
  static final VoiceNavigationService instance = VoiceNavigationService._();

  final FlutterTts _flutterTts = FlutterTts();
  
  bool _isSpeaking = false;
  bool _isVoiceNavigationActive = false;
  String _currentLocale = '';

  bool get isVoiceNavigationActive => _isVoiceNavigationActive;
  bool get isSpeaking => _isSpeaking;

  /// Initializes TTS settings and tries to pick an Indian Female voice
  Future<void> init() async {
    await _flutterTts.setVolume(1.0);
    // Slightly higher pitch generally sounds more female if the default is male
    await _flutterTts.setPitch(1.2); 
    await _flutterTts.setSpeechRate(0.55); // Slightly faster speech rate
    
    _flutterTts.setStartHandler(() {
      _isSpeaking = true;
      notifyListeners();
    });

    _flutterTts.setCompletionHandler(() {
      _isSpeaking = false;
      notifyListeners();
    });

    _flutterTts.setErrorHandler((msg) {
      _isSpeaking = false;
      notifyListeners();
    });
  }

  /// Toggles the global voice navigation guide mode
  Future<void> toggleVoiceNavigation(String featureKey) async {
    _isVoiceNavigationActive = !_isVoiceNavigationActive;
    notifyListeners();

    if (_isVoiceNavigationActive) {
      // If just turned on, speak the current feature
      await speakFeature(featureKey, force: true);
    } else {
      // If turned off, stop any ongoing speech
      await stop();
    }
  }

  /// Stops current speech
  Future<void> stop() async {
    await _flutterTts.stop();
    _isSpeaking = false;
    notifyListeners();
  }

  /// Speaks the description based on the feature key and current language
  /// If [force] is true, it speaks regardless of [isVoiceNavigationActive].
  /// Normally called in initState of pages, so it only speaks if active.
  Future<void> speakFeature(String featureKey, {bool force = false}) async {
    if (!_isVoiceNavigationActive && !force) return;

    await stop(); // stop previous speech

    final lang = languageProvider.lang;
    String textToSpeak = '';
    String ttsLocale = 'en-IN';

    if (lang == 'hi') {
      ttsLocale = 'hi-IN';
      textToSpeak = _hiStrings[featureKey] ?? 'इस सुविधा का विवरण उपलब्ध नहीं है।';
    } else if (lang == 'mr') {
      ttsLocale = 'mr-IN';
      textToSpeak = _mrStrings[featureKey] ?? 'या सुविधेचे वर्णन उपलब्ध नाही.';
    } else {
      ttsLocale = 'en-IN';
      textToSpeak = _enStrings[featureKey] ?? 'Description for this feature is not available.';
    }

    // Only set language if it changed to reduce start latency
    if (_currentLocale != ttsLocale) {
      await _flutterTts.setLanguage(ttsLocale);
      _currentLocale = ttsLocale;
    }
    await _flutterTts.speak(textToSpeak);
  }

  // --- Feature Strings Dictionary ---

  static const Map<String, String> _enStrings = {
    'main': 'Welcome to the dashboard. You can search for services, view active bookings, and explore categories. Tap on any service like Electrician or Plumber to proceed.',
    'home_tab': 'Home screen. Here you can search for services and browse categories.',
    'bookings_tab': 'My Bookings screen. Here you can view your active and past service requests.',
    'payments_tab': 'Payments screen. View your transaction history and pending bills.',
    'profile_tab': 'Profile screen. Manage your account settings, addresses, and preferences.',
    'booking_tracking': 'Live tracking screen. You can track your worker\'s live location on the map, and see the estimated time of arrival.',
    'emergency_service': 'Emergency Service screen. If you have an urgent issue, you can immediately find a worker here.',
    'bulk_booking': 'Bulk Booking screen. Select whether this is for household work or a large commercial project.',
    'ai_matching': 'Auto Worker Matching screen. Describe your problem, upload a photo, and our system will find the perfect worker for you.',
    'chat': 'Chat screen. Here you can send text or voice messages to your worker. Type your message at the bottom and press send.',
    'estimate_review': 'Estimate review screen. Please review the service charges and materials estimated by the worker. You can approve it or request changes.',
    'inspection_in_progress': 'Inspection in progress. The worker has arrived and is currently inspecting the site. Please wait for them to provide the final estimate.',
    'manual_invoice': 'Invoice screen. Please review the final bill details before making the payment. You can pay securely via UPI or cash.',
    'payment_success': 'Payment successful. Your payment has been successfully received. Thank you for using our service!',
    'rate_review': 'Rate and review screen. Please share your feedback and rate the worker\'s performance out of five stars.',
    'service_in_progress': 'Service in progress. The worker is currently doing the job. You can view the estimated completion time on this screen.',
    'work_completed': 'Work completed. The worker has successfully finished the service. You can now proceed to view the invoice and make the final payment.',
    'worker_home': 'Worker Home screen. Here you can see your daily summary, manage your availability, and view new service requests.',
    'worker_availability': 'Availability Toggle. Turn this on to receive new service requests. Turn it off if you are not available to work.',
    'worker_emergency_jobs': 'Emergency Jobs. Tap here to view high priority jobs that need immediate attention.',
    'worker_todays_summary': 'Today\'s Summary. This section shows your total earnings and jobs completed today.',
    'worker_current_job': 'Current Job. Shows the details of the service request you are currently working on.',
    'worker_new_request': 'New Service Request. You have a new booking request. Tap view request to see the details.',
    'worker_home_tab': 'Home Tab. View your daily summary and new requests.',
    'worker_jobs_tab': 'Jobs Tab. View your upcoming and completed jobs.',
    'worker_earnings_tab': 'Earnings Tab. Track your income, dividends, and transactions.',
    'worker_welfare_tab': 'Welfare Tab. Access benefits and financial schemes.',
    'worker_profile_tab': 'Profile Tab. Manage your account and settings.',
    'worker_service_request_screen': 'Service Request screen. Here you can see the customer location, the problem description, and estimated payout. You can choose to Accept or Decline the request.',
    'worker_enroute_screen': 'Job Details screen. You are on the way to the customer. This screen shows the live map, distance, and customer contact options. Tap Mark as Arrived once you reach the location.',
    'worker_job_details_screen': 'Job Details screen. Here you can see the customer location, the problem description, estimated payout, and mark the job as completed once finished.',
  };

  static const Map<String, String> _hiStrings = {
    'main': 'डैशबोर्ड में आपका स्वागत है। यहाँ आप सेवाएँ खोज सकते हैं, अपनी बुकिंग देख सकते हैं, और इलेक्ट्रीशियन या प्लंबर जैसी श्रेणियों को चुन सकते हैं।',
    'home_tab': 'होम स्क्रीन। यहाँ आप सेवाओं की खोज कर सकते हैं और श्रेणियाँ ब्राउज़ कर सकते हैं।',
    'bookings_tab': 'मेरी बुकिंग स्क्रीन। यहाँ आप अपने सक्रिय और पिछले सेवा अनुरोध देख सकते हैं।',
    'payments_tab': 'भुगतान स्क्रीन। अपना लेन-देन इतिहास और लंबित बिल देखें।',
    'profile_tab': 'प्रोफ़ाइल स्क्रीन। अपने खाता सेटिंग, पते और प्राथमिकताओं को प्रबंधित करें।',
    'booking_tracking': 'लाइव ट्रैकिंग स्क्रीन। यहाँ आप नक्शे पर अपने वर्कर की लाइव लोकेशन देख सकते हैं, और आने का अनुमानित समय जान सकते हैं।',
    'emergency_service': 'आपातकालीन सेवा स्क्रीन। यदि आपको कोई तत्काल समस्या है, तो आप तुरंत यहाँ एक वर्कर ढूंढ सकते हैं।',
    'bulk_booking': 'बल्क बुकिंग स्क्रीन। चुनें कि यह घरेलू काम के लिए है या किसी बड़ी व्यावसायिक परियोजना के लिए।',
    'ai_matching': 'ऑटो वर्कर मैचिंग स्क्रीन। अपनी समस्या का वर्णन करें, एक फोटो अपलोड करें, और हमारा सिस्टम आपके लिए सही वर्कर खोजेगा।',
    'chat': 'चैट स्क्रीन। यहाँ आप अपने वर्कर को संदेश भेज सकते हैं। नीचे अपना संदेश टाइप करें और भेजें दबाएं।',
    'estimate_review': 'अनुमान समीक्षा स्क्रीन। कृपया वर्कर द्वारा अनुमानित सर्विस चार्ज और सामग्री की जांच करें। आप इसे मंजूर कर सकते हैं या बदलाव मांग सकते हैं।',
    'inspection_in_progress': 'निरीक्षण चल रहा है। वर्कर पहुँच गया है और साइट की जांच कर रहा है। कृपया उनके अनुमान का इंतजार करें।',
    'manual_invoice': 'इनवॉइस स्क्रीन। कृपया भुगतान करने से पहले अंतिम बिल विवरण जांच लें। आप यूपीआई या नकद भुगतान कर सकते हैं।',
    'payment_success': 'भुगतान सफल रहा। आपका भुगतान सफलतापूर्वक प्राप्त हो गया है। हमारी सेवा का उपयोग करने के लिए धन्यवाद!',
    'rate_review': 'रेट और रिव्यू स्क्रीन। कृपया अपनी प्रतिक्रिया साझा करें और वर्कर के काम को पांच में से स्टार दें।',
    'service_in_progress': 'सेवा चल रही है। वर्कर अभी काम कर रहा है। आप यहाँ काम पूरा होने का अनुमानित समय देख सकते हैं।',
    'work_completed': 'काम पूरा हुआ। वर्कर ने सफलतापूर्वक सेवा समाप्त कर ली है। अब आप इनवॉइस देख सकते हैं और भुगतान कर सकते हैं।',
    'worker_home': 'वर्कर होम स्क्रीन। यहाँ आप अपना दैनिक सारांश देख सकते हैं, अपनी उपलब्धता बदल सकते हैं, और नए सेवा अनुरोध देख सकते हैं।',
    'worker_availability': 'उपलब्धता टॉगल। नए सेवा अनुरोध प्राप्त करने के लिए इसे चालू करें। यदि आप काम के लिए उपलब्ध नहीं हैं तो इसे बंद कर दें।',
    'worker_emergency_jobs': 'आपातकालीन नौकरियां। उच्च प्राथमिकता वाली नौकरियां देखने के लिए यहां टैप करें जिन्हें तुरंत ध्यान देने की आवश्यकता है।',
    'worker_todays_summary': 'आज का सारांश। यह भाग आपकी आज की कुल कमाई और पूरे किए गए काम दिखाता है।',
    'worker_current_job': 'वर्तमान काम। उस सेवा अनुरोध का विवरण दिखाता है जिस पर आप वर्तमान में काम कर रहे हैं।',
    'worker_new_request': 'नया सेवा अनुरोध। आपके पास एक नया बुकिंग अनुरोध है। विवरण देखने के लिए अनुरोध देखें पर टैप करें।',
    'worker_home_tab': 'होम टैब। अपना दैनिक सारांश और नए अनुरोध देखें।',
    'worker_jobs_tab': 'जॉब्स टैब। अपनी आने वाली और पूरी हो चुकी नौकरियां देखें।',
    'worker_earnings_tab': 'कमाई टैब। अपनी आय, लाभांश, और लेनदेन पर नज़र रखें।',
    'worker_welfare_tab': 'कल्याण टैब। लाभों और वित्तीय योजनाओं तक पहुंचें।',
    'worker_profile_tab': 'प्रोफ़ाइल टैब। अपना खाता और सेटिंग्स प्रबंधित करें।',
    'worker_service_request_screen': 'सेवा अनुरोध स्क्रीन। यहाँ आप ग्राहक का स्थान, समस्या का विवरण और अनुमानित भुगतान देख सकते हैं। आप अनुरोध को स्वीकार या अस्वीकार कर सकते हैं।',
    'worker_enroute_screen': 'जॉब विवरण स्क्रीन। आप ग्राहक के रास्ते में हैं। यह स्क्रीन लाइव मैप, दूरी और ग्राहक संपर्क विकल्प दिखाती है। स्थान पर पहुंचने के बाद मार्क ऐज़ अराइव्ड पर टैप करें।',
    'worker_job_details_screen': 'जॉब विवरण स्क्रीन। यहाँ आप ग्राहक का स्थान, समस्या का विवरण, अनुमानित भुगतान देख सकते हैं और काम पूरा होने के बाद उसे पूरा हुआ मार्क कर सकते हैं।',
  };

  static const Map<String, String> _mrStrings = {
    'main': 'डॅशबोर्डवर आपले स्वागत आहे. येथे आपण सेवा शोधू शकता, आपली सक्रिय बुकिंग पाहू शकता आणि इलेक्ट्रिशियन किंवा प्लंबर सारख्या श्रेणी निवडू शकता.',
    'home_tab': 'होम स्क्रीन. येथे आपण सेवा शोधू शकता आणि श्रेणी ब्राउझ करू शकता.',
    'bookings_tab': 'माझी बुकिंग स्क्रीन. येथे आपण आपले सक्रिय आणि मागील सेवा विनंत्या पाहू शकता.',
    'payments_tab': 'पेमेंट स्क्रीन. आपला व्यवहार इतिहास आणि प्रलंबित बिले पहा.',
    'profile_tab': 'प्रोफाइल स्क्रीन. आपले खाते सेटिंग्ज, पत्ते आणि प्राधान्ये व्यवस्थापित करा.',
    'booking_tracking': 'लाइव्ह ट्रॅकिंग स्क्रीन. येथे आपण नकाशावर आपल्या कामगाराचे थेट लोकेशन पाहू शकता आणि त्यांच्या येण्याची अंदाजित वेळ पाहू शकता.',
    'emergency_service': 'आणीबाणी सेवा स्क्रीन. जर आपल्याला एखादी तातडीची समस्या असेल, तर आपण येथे त्वरित कामगार शोधू शकता.',
    'bulk_booking': 'बल्क बुकिंग स्क्रीन. हे घरगुती कामासाठी आहे की मोठ्या व्यावसायिक प्रकल्पासाठी ते निवडा.',
    'ai_matching': 'ऑटो वर्कर मॅचिंग स्क्रीन. आपल्या समस्येचे वर्णन करा, एक फोटो अपलोड करा, आणि आमची सिस्टम आपल्यासाठी योग्य कामगार शोधेल.',
    'chat': 'चॅट स्क्रीन. येथे आपण आपल्या कामगाराला मेसेज पाठवू शकता. खाली आपला मेसेज टाइप करा आणि सेंड दाबा.',
    'estimate_review': 'अंदाज पुनरावलोकन स्क्रीन. कृपया कामगाराने दिलेल्या सर्व्हिस चार्ज आणि साहित्याच्या अंदाजाची तपासणी करा. आपण मंजूर करू शकता किंवा बदल सांगू शकता.',
    'inspection_in_progress': 'तपासणी सुरू आहे. कामगार आला आहे आणि साइटची तपासणी करत आहे. कृपया त्यांच्या अंदाजाची प्रतीक्षा करा.',
    'manual_invoice': 'इनव्हॉइस स्क्रीन. कृपया पेमेंट करण्यापूर्वी अंतिम बिलाचा तपशील तपासा. आपण यूपीआय किंवा रोख पेमेंट करू शकता.',
    'payment_success': 'पेमेंट यशस्वी झाले. आपले पेमेंट यशस्वीरित्या प्राप्त झाले आहे. आमच्या सेवेचा वापर केल्याबद्दल धन्यवाद!',
    'rate_review': 'रेट आणि रिव्ह्यू स्क्रीन. कृपया आपला अभिप्राय सामायिक करा आणि कामगाराला पाच पैकी स्टार द्या.',
    'service_in_progress': 'सेवा सुरू आहे. कामगार सध्या काम करत आहे. काम पूर्ण होण्याची अंदाजित वेळ आपण येथे पाहू शकता.',
    'work_completed': 'काम पूर्ण झाले. कामगाराने यशस्वीरित्या सेवा पूर्ण केली आहे. आता आपण इनव्हॉइस पाहू शकता आणि पेमेंट करू शकता.',
    'worker_home': 'वर्कर होम स्क्रीन. येथे आपण आपला दैनंदिन सारांश पाहू शकता, आपली उपलब्धता बदलू शकता आणि नवीन सेवा विनंत्या पाहू शकता.',
    'worker_availability': 'उपलब्धता टॉगल. नवीन सेवा विनंत्या प्राप्त करण्यासाठी हे चालू करा. आपण कामासाठी उपलब्ध नसल्यास ते बंद करा.',
    'worker_emergency_jobs': 'आणीबाणीच्या नोकर्‍या. उच्च प्राधान्य असलेल्या नोकर्‍या पाहण्यासाठी येथे टॅप करा ज्यावर त्वरित लक्ष देणे आवश्यक आहे.',
    'worker_todays_summary': 'आजचा सारांश. हा भाग तुमची आजची एकूण कमाई आणि पूर्ण झालेली कामे दाखवतो.',
    'worker_current_job': 'सध्याचे काम. तुम्ही सध्या ज्या सेवा विनंतीवर काम करत आहात त्याचे तपशील दाखवते.',
    'worker_new_request': 'नवीन सेवा विनंती. तुमच्याकडे नवीन बुकिंग विनंती आहे. तपशील पाहण्यासाठी विनंती पहा वर टॅप करा.',
    'worker_home_tab': 'होम टॅब. तुमचा दैनंदिन सारांश आणि नवीन विनंत्या पहा.',
    'worker_jobs_tab': 'जॉब्स टॅब. तुमची आगामी आणि पूर्ण झालेली कामे पहा.',
    'worker_earnings_tab': 'कमाई टॅब. तुमचे उत्पन्न, लाभांश आणि व्यवहारांचा मागोवा घ्या.',
    'worker_welfare_tab': 'कल्याण टॅब. लाभ आणि आर्थिक योजनांमध्ये प्रवेश करा.',
    'worker_profile_tab': 'प्रोफाइल टॅब. तुमचे खाते आणि सेटिंग्ज व्यवस्थापित करा.',
    'worker_service_request_screen': 'सेवा विनंती स्क्रीन. येथे आपण ग्राहकाचे स्थान, समस्येचे वर्णन आणि अंदाजित पेआउट पाहू शकता. आपण विनंती स्वीकारू किंवा नाकारू शकता.',
    'worker_enroute_screen': 'जॉब तपशील स्क्रीन. आपण ग्राहकाच्या वाटेवर आहात. ही स्क्रीन थेट नकाशा, अंतर आणि ग्राहक संपर्क पर्याय दर्शवते. आपण स्थानावर पोहोचल्यावर मार्क अ‍ॅज अरायव्हड वर टॅप करा.',
    'worker_job_details_screen': 'जॉब तपशील स्क्रीन. येथे आपण ग्राहकाचे स्थान, समस्येचे वर्णन, अंदाजित पेआउट पाहू शकता आणि काम पूर्ण झाल्यावर ते पूर्ण झाले म्हणून चिन्हांकित करू शकता.',
  };
}
