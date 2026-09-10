import os

strings_to_add = """
  // --- Remaining Files ---
  String get rating4_9 => _t('4.9', '4.9', '4.9');
  String get rupees490 => _t('₹490.00', '₹490.00', '₹490.00');
  String get rating3_5 => _t('3.5', '3.5', '3.5');
  String get time1028AM => _t('10:28 AM', 'सुबह 10:28 बजे', 'सकाळी 10:28');
  
  // Earnings Screen
  String get pro => _t('PRO', 'प्रो', 'प्रो');
  String get rupees825 => _t('₹825', '₹825', '₹825');
  String get oneK => _t('1k', '1k', '1k');
  String get twoK => _t('2k', '2k', '2k');
  String get threeK => _t('3k', '3k', '3k');
  String get fourK => _t('4k', '4k', '4k');
  String get sixK => _t('6k', '6k', '6k');
  String get twentyTwo => _t('22', '22', '22');

  // Emergency Request Screen
  String get requestAccepted => _t('Request Accepted!', 'अनुरोध स्वीकार किया गया!', 'विनंती स्वीकारली!');
  String get goToNavigation => _t('Go to Navigation', 'नेविगेशन पर जाएं', 'नेव्हिगेशनवर जा');
  String get urgentServiceNeeded => _t('Urgent service needed', 'तत्काल सेवा की आवश्यकता है', 'तातडीची सेवा आवश्यक आहे');
  String get highPriority => _t('High Priority', 'उच्च प्राथमिकता', 'उच्च प्राथमिकता');
  String get justNow => _t('Just now', 'अभी-अभी', 'आत्ताच');
  String get autoDeclineIn => _t('Auto-decline in', 'स्वतः अस्वीकार', 'स्वयं-नकार');
  String get rohitSharma => _t('Rohit Sharma', 'रोहित शर्मा', 'रोहित शर्मा');
  String get rating4_5 => _t('(4.5)', '(4.5)', '(4.5)');
  String get phoneNumberLabel => _t('Phone Number', 'फ़ोन नंबर', 'फोन नंबर');
  String get phoneDummy => _t('+91 98765 43210', '+91 98765 43210', '+91 98765 43210');
  String get customerLocation => _t('Customer Location', 'ग्राहक का स्थान', 'ग्राहकाचे स्थान');
  String get cityHospital => _t('City Hospital', 'सिटी अस्पताल', 'सिटी हॉस्पिटल');
  String get greenwoodHeightsOnly => _t('Greenwood Heights', 'ग्रीनवुड हाइट्स', 'ग्रीनवुड हाइट्स');
  String get sector12 => _t('Sector 12', 'सेक्टर 12', 'सेक्टर 12');
  String get google => _t('Google', 'गूगल', 'गूगल');
  String get quickMessage => _t('Quick message', 'त्वरित संदेश', 'त्वरित संदेश');
  String get carryFullToolkit => _t('Carry full toolkit', 'पूरी टूलकिट साथ रखें', 'संपूर्ण टूलकिट सोबत ठेवा');
  String get emergencyJobsRequire => _t('Emergency jobs require immediate readiness. Bring all essential tools.', 'आपातकालीन कार्यों के लिए तत्काल तैयारी की आवश्यकता होती है। सभी आवश्यक उपकरण लाएं।', 'आणीबाणीच्या नोकऱ्यांसाठी त्वरित तयारी आवश्यक आहे. सर्व आवश्यक साधने आणा.');

  // Enroute Screen
  String get dispatch8492 => _t('Dispatch #8492', 'डिस्पैच #8492', 'डिस्पॅच #8492');
  String get coopLiveRoute => _t('Cooperative Worker Guild Live Route', 'सहकारी श्रमिक गिल्ड लाइव रूट', 'सहकारी कामगार गिल्ड लाईव्ह मार्ग');
  String get youAreOnTheWay => _t("You're On The Way", 'आप रास्ते में हैं', 'तुम्ही वाटेत आहात');
  String get customerNotified => _t('Customer Amit Sharma has been notified that you are traveling to the location.', 'ग्राहक अमित शर्मा को सूचित कर दिया गया है कि आप स्थान पर यात्रा कर रहे हैं।', 'ग्राहक अमित शर्मा यांना तुम्ही त्या ठिकाणी प्रवास करत असल्याची माहिती देण्यात आली आहे.');
  String get estArrival8mins => _t('Est. arrival: 8 mins • 2.4 km', 'अनुमानित आगमन: 8 मिनट • 2.4 किमी', 'अंदाजे आगमन: 8 मिनिटे • 2.4 किमी');
  String get eta1022AM => _t('ETA 10:22 AM (~8 mins)', 'ईटीए 10:22 पूर्वाह्न (~8 मिनट)', 'ईटीए सकाळी 10:22 (~8 मिनिटे)');
  String get sataraCoopHub => _t('Satara Co-op Hub', 'सतारा को-ऑप हब', 'सातारा को-ऑप हब');
  String get greenwoodHtsF402 => _t('Greenwood Hts F-402', 'ग्रीनवुड हाइट्स एफ-402', 'ग्रीनवुड हायट्स एफ-402');
  String get googleMaps => _t('Google Maps', 'गूगल मैप्स', 'गुगल मॅप्स');
  String get emergencyPipeLeak => _t('Emergency pipe leak repair', 'आपातकालीन पाइप लीक मरम्मत', 'आणीबाणी पाईप लीक दुरुस्ती');
  String get initialsAS => _t('AS', 'AS', 'AS');
  String get verifiedResidentCustomer => _t('Verified Resident Customer', 'सत्यापित निवासी ग्राहक', 'सत्यापित निवासी ग्राहक');
  String get arrivalWindow => _t('ARRIVAL WINDOW', 'आगमन विंडो', 'आगमन विंडो');
  String get in16Mins => _t('(In 16 mins)', '(16 मिनट में)', '(16 मिनिटांत)');
  String get centralSataraLandmark => _t('Central Satara, Landmark: Near Apex Hospital', 'मध्य सतारा, लैंडमार्क: एपेक्स अस्पताल के पास', 'मध्य सातारा, लँडमार्क: एपेक्स हॉस्पिटल जवळ');
  String get gateCode402 => _t('Gate Code: #402', 'गेट कोड: #402', 'गेट कोड: #402');
  String get fourthFlrLift => _t('4th Flr via Lift', 'लिफ्ट से चौथी मंजिल', 'लिफ्टद्वारे चौथा मजला');
  String get visitingFee100Paid => _t('Visiting Fee: ₹100 Paid', 'विजिटिंग शुल्क: ₹100 का भुगतान किया गया', 'भेट देण्याची फी: ₹100 भरले');
  String get escrowed => _t('Escrowed', 'एस्क्रो किया गया', 'एस्क्रो केले');
  String get coopJobLifecycle => _t('Cooperative Job Lifecycle', 'सहकारी नौकरी जीवनचक्र', 'सहकारी नोकरी जीवनचक्र');
  String get step3of8 => _t('Step 3 of 8', '8 में से चरण 3', '8 पैकी 3 री पायरी');
  String get rupees100Paid => _t('₹100 Paid', '₹100 का भुगतान किया गया', '₹100 भरले');
  String get iveArrived => _t("I've Arrived", 'मैं पहुंच गया हूँ', 'मी पोहोचलो आहे');
  String get tapWhenReach => _t('Tap this when you reach Greenwood Heights to notify Amit and unlock the inspection checklist.', 'अमित को सूचित करने और निरीक्षण चेकलिस्ट को अनलॉक करने के लिए ग्रीनवुड हाइट्स पहुंचने पर इसे टैप करें।', 'अमितला सूचित करण्यासाठी आणि तपासणी चेकलिस्ट अनलॉक करण्यासाठी तुम्ही ग्रीनवुड हाइट्सवर पोहोचता तेव्हा हे टॅप करा.');

  // Estimate Screen
  String get plRep204 => _t('#PL-REP-204', '#PL-REP-204', '#PL-REP-204');
  String get coopVerified => _t('Co-op Verified', 'को-ऑप सत्यापित', 'को-ऑप सत्यापित');

  // Job success
  String get rupees390 => _t('₹390.00', '₹390.00', '₹390.00');
  String get rupees0 => _t('₹0.00', '₹0.00', '₹0.00');
  String get rupees100 => _t('₹100.00', '₹100.00', '₹100.00');

  // Reschedule
  String get rescheduleHint => _t('E.g., I am currently occupied with another job and will be slightly delayed...', 'उदा., मैं वर्तमान में किसी अन्य कार्य में व्यस्त हूँ और मुझे थोड़ी देर हो जाएगी...', 'उदा., मी सध्या दुसऱ्या कामात व्यस्त आहे आणि मला थोडा उशीर होईल...');
  String get rescheduleNote => _t('Note: Submitting this will notify the customer. Once they accept the new time, they will be prompted to pay ₹100 visiting charges to confirm your booking.', 'नोट: इसे सबमिट करने से ग्राहक को सूचित कर दिया जाएगा। एक बार जब वे नया समय स्वीकार कर लेते हैं, तो उन्हें आपकी बुकिंग की पुष्टि करने के लिए ₹100 विज़िटिंग शुल्क का भुगतान करने के लिए कहा जाएगा।', 'नोंद: हे सबमिट केल्याने ग्राहकाला सूचित केले जाईल. त्यांनी नवीन वेळ स्वीकारल्यानंतर, त्यांना तुमचे बुकिंग निश्चित करण्यासाठी ₹100 भेट देण्याची फी भरण्यास सांगितले जाईल.');

  // Service request
  String get coopDispatch8492 => _t('Co-op Dispatch #8492', 'को-ऑप डिस्पैच #8492', 'को-ऑप डिस्पॅच #8492');
  String get acRepairServicing => _t('AC Repair & Servicing', 'एसी मरम्मत और सर्विसिंग', 'एसी दुरुस्ती आणि सर्व्हिसिंग');
  String get sr4092 => _t('SR-4092', 'SR-4092', 'SR-4092');

  // Transaction Details
  String get may20_1030 => _t('20 May 2025, 10:30 AM', '20 मई 2025, सुबह 10:30 बजे', '20 मे 2025, सकाळी 10:30');
  String get jobIdReq => _t('Job ID: #REQ-250520-00123', 'जॉब आईडी: #REQ-250520-00123', 'जॉब आयडी: #REQ-250520-00123');
  String get visits2at600 => _t('2 verified visits @ ₹600 each', '2 सत्यापित विज़िट @ ₹600 प्रत्येक', '2 सत्यापित भेटी @ ₹600 प्रत्येक');
  String get rupees1200 => _t('₹1,200', '₹1,200', '₹1,200');
  String get visits2at150 => _t('2 visits @ ₹150 each', '2 विज़िट @ ₹150 प्रत्येक', '2 भेटी @ ₹150 प्रत्येक');
  String get rupees300 => _t('₹300', '₹300', '₹300');
  String get rupees1500 => _t('₹1,500', '₹1,500', '₹1,500');
  String get may20_0345 => _t('20 May 2025, 03:45 PM', '20 मई 2025, शाम 03:45 बजे', '20 मे 2025, दुपारी 03:45');
  String get refTxn456721 => _t('Ref. #TXN456721', 'संदर्भ #TXN456721', 'संदर्भ #TXN456721');
  String get amountCreditedDesc => _t('Amount will be credited to your bank account within 1-2 business days.', 'राशि 1-2 व्यावसायिक दिनों के भीतर आपके बैंक खाते में जमा कर दी जाएगी।', 'रक्कम 1-2 व्यावसायिक दिवसांत तुमच्या बँक खात्यात जमा केली जाईल.');

  // Scheme Details
  String get requestForwardedDesc => _t('Your request has been forwarded to the cooperative office. An administrator will process your application shortly.', 'आपका अनुरोध सहकारी कार्यालय को भेज दिया गया है। एक प्रशासक शीघ्र ही आपके आवेदन पर कार्रवाई करेगा।', 'तुमची विनंती सहकारी कार्यालयाकडे पाठवली आहे. प्रशासक लवकरच तुमच्या अर्जावर प्रक्रिया करेल.');
  String get providesHealthInsuranceDesc => _t('Provides health insurance coverage of up to ₹5 lakh per family per year for secondary and tertiary hospitalization.', 'माध्यमिक और तृतीयक अस्पताल में भर्ती होने के लिए प्रति वर्ष प्रति परिवार ₹5 लाख तक का स्वास्थ्य बीमा कवरेज प्रदान करता है।', 'माध्यमिक आणि तृतीयक रुग्णालयात दाखल करण्यासाठी प्रति वर्ष प्रति कुटुंब ₹5 लाखांपर्यंतचे आरोग्य विमा संरक्षण प्रदान करते.');
  String get upTo5Lakh => _t('Up to ₹5,00,000', '₹5,00,000 तक', '₹5,00,000 पर्यंत');
  String get allFamilyMembers => _t('All family members', 'सभी परिवार के सदस्य', 'सर्व कुटुंबातील सदस्य');
  String get networkHospitals => _t('Network hospitals', 'नेटवर्क अस्पताल', 'नेटवर्क रुग्णालये');

  // Welfare Profile
  String get workerWelfareProfile => _t('Worker Welfare Profile', 'श्रमिक कल्याण प्रोफ़ाइल', 'कामगार कल्याण प्रोफाइल');
  String get nameLabel => _t('Name', 'नाम', 'नाव');
  String get rameshKumar => _t('Ramesh Kumar', 'रमेश कुमार', 'रमेश कुमार');
  String get cooperativeLabel => _t('Cooperative', 'सहकारी', 'सहकारी');
  String get delhiTradesCoop => _t('Delhi Trades Co-op', 'दिल्ली ट्रेड्स को-ऑप', 'दिल्ली ट्रेड्स को-ऑप');
  String get jan12_2025 => _t('12 Jan 2025', '12 जनवरी 2025', '12 जाने 2025');
  String get updateProfile => _t('Update Profile', 'प्रोफ़ाइल अपडेट करें', 'प्रोफाइल अपडेट करा');
  
  String get autoDeclineSec(int sec) => _t('$sec sec', '$sec सेकंड', '$sec सेकंद');
"""

def apply():
    filepath = r'C:\SIH-App\lib\l10n\worker_strings.dart'
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if '// --- Remaining Files ---' not in content:
        content = content.replace('  /// Helper: returns [en], [hi] or [mr] based on current lang', strings_to_add + '\n  /// Helper: returns [en], [hi] or [mr] based on current lang')
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        print("Updated worker_strings.dart")

if __name__ == "__main__":
    apply()
