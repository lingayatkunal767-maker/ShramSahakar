import sys, os, re
sys.stdout.reconfigure(encoding='utf-8')

# The exact strings found in the 5 phase 1 files and what to replace them with.
REPLACEMENTS = {
    # ai_recommended_workers_screen.dart
    r"'Top Matches for your request'": "languageProvider.customerStrings.topMatchesForYourRequest",
    r"'Auto worker matching'": "languageProvider.customerStrings.autoWorkerMatching",
    r"'Tell us about your problem'": "languageProvider.customerStrings.tellUsAboutYourProblem",
    r"'Help us find the right worker'": "languageProvider.customerStrings.helpUsFindTheRightWorker",
    r"'Share a few details about your problem and our AI will find suitable cooperative workers for you.'": "languageProvider.customerStrings.shareAFewDetailsProblemAI",
    r"'Tell us your problem'": "languageProvider.customerStrings.tellUsYourProblem",
    r"'Describe what you need help with'": "languageProvider.customerStrings.describeWhatYouNeedHelpWith",
    r"'Example: My kitchen sink is leaking and needs repair.'": "languageProvider.customerStrings.exampleKitchenSink",
    r"'Add a photo'": "languageProvider.customerStrings.addAPhoto",
    r"'A photo helps the worker understand your request better.'": "languageProvider.customerStrings.photoHelpsWorker",
    r"'Take Photo'": "languageProvider.customerStrings.takePhoto",
    r"'Upload Photo'": "languageProvider.customerStrings.uploadPhoto",
    r"'Remove'": "languageProvider.customerStrings.remove",
    r"'Replace'": "languageProvider.customerStrings.replace",
    r"'When do you need the worker?'": "languageProvider.customerStrings.whenDoYouNeedTheWorker",
    r"'Today'": "languageProvider.customerStrings.today",
    r"'Schedule'": "languageProvider.customerStrings.schedule",
    r"'Service Location'": "languageProvider.customerStrings.serviceLocation",
    r"'Ahmednagar, Maharashtra'": "languageProvider.customerStrings.ahmednagarMaharashtra",
    r"'Change'": "languageProvider.customerStrings.change",
    r"'Find My Worker'": "languageProvider.customerStrings.findMyWorker",
    r"'Kitchen sink is leaking.'": "languageProvider.customerStrings.kitchenSinkLeaking",
    r"'Today\n• 6:00 PM'": "languageProvider.customerStrings.today6PM",
    r"'Today • 6:00 PM'": "languageProvider.customerStrings.today6PMLine",
    r"'Match reason: Plumbing specialist.'": "languageProvider.customerStrings.matchReasonPlumbing",
    r"'Nearby: 2.4 km'": "languageProvider.customerStrings.nearby2_4km",
    r"'2.4 km away'": "languageProvider.customerStrings.away2_4km",
    r"'Visiting: ₹100'": "languageProvider.customerStrings.visiting100",
    r"'Working: ₹400'": "languageProvider.customerStrings.working400",
    r"'5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair'": "languageProvider.customerStrings.exp5YrsPlumbing",
    r"'Ramesh Patil'": "languageProvider.customerStrings.rameshPatil",
    r"'Suresh Jadhav'": "languageProvider.customerStrings.sureshJadhav",
    r"'Mahesh More'": "languageProvider.customerStrings.maheshMore",
    r"'\$exp • \$skills'": "languageProvider.customerStrings.expSkills(exp, skills)",
    r"'Visiting: \$visitingPrice'": "languageProvider.customerStrings.visitingPriceDyn(visitingPrice)",
    r"'Working: \$workingPrice'": "languageProvider.customerStrings.workingPriceDyn(workingPrice)",
    r"'\$reviews'": "languageProvider.customerStrings.reviewsDyn(reviews)",
    r"' (\$reviews reviews)'": "languageProvider.customerStrings.reviewsCountDyn(reviews)",
    r"' (\${worker['reviews']} reviews)'": "languageProvider.customerStrings.reviewsCountDyn(worker['reviews'].toString())",
    r"'(128)'": "languageProvider.customerStrings.reviews128",
    r"'(128 reviews)'": "languageProvider.customerStrings.reviews128Count",
    r"'128 Jobs'": "languageProvider.customerStrings.jobs128",
    r"'(128 Jobs)'": "languageProvider.customerStrings.jobs128Bracket",
    r"'5+ Years'": "languageProvider.customerStrings.years5Plus",
    r"'Active Member • Ahmednagar,\\nMaharashtra'": "languageProvider.customerStrings.activeMemberAhmednagar",
    r"'Shivshakti Kamgar Seva Society'": "languageProvider.customerStrings.shivshaktiSociety",
    r"'ABOUT'": "languageProvider.customerStrings.aboutCaps",
    r"'EXPERIENCE & SKILLS'": "languageProvider.customerStrings.experienceSkillsCaps",
    r"'SERVICE & PRICING'": "languageProvider.customerStrings.servicePricingCaps",
    r"'AVAILABILITY'": "languageProvider.customerStrings.availabilityCaps",
    r"'REVIEWS'": "languageProvider.customerStrings.reviewsCaps",
    r"'Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.'": "languageProvider.customerStrings.experiencedPlumberDesc1",
    r"'Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.'": "languageProvider.customerStrings.experiencedPlumberDesc2",
    r"'₹100 visiting/inspection charge will be requested only after the worker accepts your request.'": "languageProvider.customerStrings.visitingChargeNotice",
    r"'We\'ll match the best available professional instantly.'": "languageProvider.customerStrings.matchBestAvailableInstantly",
    r"'Requested Time: 6:00 PM'": "languageProvider.customerStrings.requestedTime6PM",
    r"'View Schedule >'": "languageProvider.customerStrings.viewSchedule",
    r"'Great service! Fixed the leak quickly and professionally. Highly recommended.'": "languageProvider.customerStrings.greatServiceReview",
    r"'Very professional and completed the work properly.'": "languageProvider.customerStrings.veryProfessionalReview",
    r"'20 May 2025'": "languageProvider.customerStrings.date20May2025",
    r"'2 days ago'": "languageProvider.customerStrings.twoDaysAgo",
    r"'Green Park Society, Pune'": "languageProvider.customerStrings.greenParkSocietyPune",
    r"'from ₹300'": "languageProvider.customerStrings.from300",
    r"'View All >'": "languageProvider.customerStrings.viewAll",
    r"'View All Reviews→'": "languageProvider.customerStrings.viewAllReviewsArrow",
    r"'Choose Worker'": "languageProvider.customerStrings.chooseWorker",
}

NEW_STRINGS_DART = """
  // Phase 1: Auto-Match & Worker Selection
  String get topMatchesForYourRequest => _t('Top Matches for your request', 'आपके अनुरोध के लिए शीर्ष मिलान', 'तुमच्या विनंतीसाठी शीर्ष सामने');
  String get autoWorkerMatching => _t('Auto worker matching', 'स्वचालित वर्कर मिलान', 'स्वयंचलित कामगार जुळवणी');
  String get tellUsAboutYourProblem => _t('Tell us about your problem', 'हमें अपनी समस्या के बारे में बताएं', 'आम्हाला तुमच्या समस्येबद्दल सांगा');
  String get helpUsFindTheRightWorker => _t('Help us find the right worker', 'सही वर्कर खोजने में हमारी मदद करें', 'योग्य कामगार शोधण्यात आम्हाला मदत करा');
  String get shareAFewDetailsProblemAI => _t('Share a few details about your problem and our AI will find suitable cooperative workers for you.', 'अपनी समस्या के बारे में कुछ विवरण साझा करें और हमारा AI आपके लिए उपयुक्त सहकारी वर्कर खोजेगा।', 'तुमच्या समस्येबद्दल काही तपशील शेअर करा आणि आमचे AI तुमच्यासाठी योग्य सहकारी कामगार शोधेल.');
  String get tellUsYourProblem => _t('Tell us your problem', 'हमें अपनी समस्या बताएं', 'आम्हाला तुमची समस्या सांगा');
  String get describeWhatYouNeedHelpWith => _t('Describe what you need help with', 'वर्णन करें कि आपको किस चीज़ में मदद चाहिए', 'तुम्हाला कशात मदत हवी आहे याचे वर्णन करा');
  String get exampleKitchenSink => _t('Example: My kitchen sink is leaking and needs repair.', 'उदाहरण: मेरे किचन का सिंक लीक हो रहा है और मरम्मत की जरूरत है।', 'उदाहरण: माझ्या स्वयंपाकघरातील सिंक गळत आहे आणि दुरुस्तीची गरज आहे.');
  String get addAPhoto => _t('Add a photo', 'एक फोटो जोड़ें', 'एक फोटो जोडा');
  String get photoHelpsWorker => _t('A photo helps the worker understand your request better.', 'फोटो वर्कर को आपके अनुरोध को बेहतर ढंग से समझने में मदद करता है।', 'फोटो कामगाराला तुमची विनंती अधिक चांगल्या प्रकारे समजून घेण्यास मदत करतो.');
  String get takePhoto => _t('Take Photo', 'फोटो लें', 'फोटो घ्या');
  String get uploadPhoto => _t('Upload Photo', 'फोटो अपलोड करें', 'फोटो अपलोड करा');
  String get remove => _t('Remove', 'हटाएं', 'काढून टाका');
  String get replace => _t('Replace', 'बदलें', 'बदला');
  String get whenDoYouNeedTheWorker => _t('When do you need the worker?', 'आपको वर्कर की आवश्यकता कब है?', 'तुम्हाला कामगाराची गरज कधी आहे?');
  String get today => _t('Today', 'आज', 'आज');
  String get schedule => _t('Schedule', 'अनुसूची', 'वेळापत्रक');
  String get serviceLocation => _t('Service Location', 'सेवा का स्थान', 'सेवा ठिकाण');
  String get ahmednagarMaharashtra => _t('Ahmednagar, Maharashtra', 'अहमदनगर, महाराष्ट्र', 'अहमदनगर, महाराष्ट्र');
  String get findMyWorker => _t('Find My Worker', 'मेरा वर्कर खोजें', 'माझा कामगार शोधा');
  String get kitchenSinkLeaking => _t('Kitchen sink is leaking.', 'किचन का सिंक लीक हो रहा है।', 'स्वयंपाकघरातील सिंक गळत आहे.');
  String get today6PM => _t('Today\\n• 6:00 PM', 'आज\\n• 6:00 PM', 'आज\\n• 6:00 PM');
  String get today6PMLine => _t('Today • 6:00 PM', 'आज • 6:00 PM', 'आज • 6:00 PM');
  String get matchReasonPlumbing => _t('Match reason: Plumbing specialist.', 'मिलान का कारण: प्लंबिंग विशेषज्ञ।', 'जुळण्याचे कारण: प्लंबिंग विशेषज्ञ.');
  String get nearby2_4km => _t('Nearby: 2.4 km', 'आसपास: 2.4 किमी', 'जवळपास: 2.4 किमी');
  String get away2_4km => _t('2.4 km away', '2.4 किमी दूर', '2.4 किमी दूर');
  String get visiting100 => _t('Visiting: ₹100', 'विजिटिंग: ₹100', 'भेट: ₹100');
  String get working400 => _t('Working: ₹400', 'कार्य: ₹400', 'काम: ₹400');
  String get exp5YrsPlumbing => _t('5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair', '5+ वर्ष का अनुभव • नल मरम्मत, पाइप फिटिंग, लीक मरम्मत', '5+ वर्षे अनुभव • नळ दुरुस्ती, पाईप फिटिंग, गळती दुरुस्ती');
  String get rameshPatil => _t('Ramesh Patil', 'रमेश पाटिल', 'रमेश पाटील');
  String get sureshJadhav => _t('Suresh Jadhav', 'सुरेश जाधव', 'सुरेश जाधव');
  String get maheshMore => _t('Mahesh More', 'महेश मोरे', 'महेश मोरे');
  String expSkills(String exp, String skills) => _t('$exp • $skills', '$exp • $skills', '$exp • $skills');
  String visitingPriceDyn(String p) => _t('Visiting: $p', 'विजिटिंग: $p', 'भेट: $p');
  String workingPriceDyn(String p) => _t('Working: $p', 'कार्य: $p', 'काम: $p');
  String reviewsDyn(String r) => _t('$r', '$r', '$r');
  String reviewsCountDyn(String r) => _t(' ($r reviews)', ' ($r समीक्षाएं)', ' ($r पुनरावलोकने)');
  String get reviews128 => _t('(128)', '(128)', '(128)');
  String get reviews128Count => _t('(128 reviews)', '(128 समीक्षाएं)', '(128 पुनरावलोकने)');
  String get jobs128 => _t('128 Jobs', '128 नौकरियां', '128 नोकर्‍या');
  String get jobs128Bracket => _t('(128 Jobs)', '(128 नौकरियां)', '(128 नोकर्‍या)');
  String get years5Plus => _t('5+ Years', '5+ वर्ष', '5+ वर्षे');
  String get activeMemberAhmednagar => _t('Active Member • Ahmednagar,\\nMaharashtra', 'सक्रिय सदस्य • अहमदनगर,\\nमहाराष्ट्र', 'सक्रिय सदस्य • अहमदनगर,\\nमहाराष्ट्र');
  String get shivshaktiSociety => _t('Shivshakti Kamgar Seva Society', 'शिवशक्ति कामगार सेवा सोसायटी', 'शिवशक्ती कामगार सेवा सोसायटी');
  String get aboutCaps => _t('ABOUT', 'के बारे में', 'विषयी');
  String get experienceSkillsCaps => _t('EXPERIENCE & SKILLS', 'अनुभव और कौशल', 'अनुभव आणि कौशल्ये');
  String get servicePricingCaps => _t('SERVICE & PRICING', 'सेवा और मूल्य निर्धारण', 'सेवा आणि किंमत');
  String get availabilityCaps => _t('AVAILABILITY', 'उपलब्धता', 'उपलब्धता');
  String get reviewsCaps => _t('REVIEWS', 'समीक्षाएं', 'पुनरावलोकने');
  String get experiencedPlumberDesc1 => _t('Experienced plumber specializing in household plumbing, tap repair, pipe fitting and leakage repair.', 'घरेलू प्लंबिंग, नल मरम्मत, पाइप फिटिंग और रिसाव मरम्मत के विशेषज्ञ अनुभवी प्लंबर।', 'घरगुती प्लंबिंग, नळ दुरुस्ती, पाईप फिटिंग आणि गळती दुरुस्ती मधील विशेषज्ञ अनुभवी प्लंबर.');
  String get experiencedPlumberDesc2 => _t('Experienced plumber with 8+ years of work experience. Specializes in leak repair, pipe installation and bathroom fitting.', '8+ वर्षों के कार्य अनुभव वाले अनुभवी प्लंबर। रिसाव मरम्मत, पाइप स्थापना और बाथरूम फिटिंग में विशेषज्ञता।', '8+ वर्षांचा कामाचा अनुभव असलेले अनुभवी प्लंबर. गळती दुरुस्ती, पाईप बसवणे आणि बाथरूम फिटिंग मध्ये विशेषज्ञता.');
  String get visitingChargeNotice => _t('₹100 visiting/inspection charge will be requested only after the worker accepts your request.', 'वर्कर द्वारा आपका अनुरोध स्वीकार करने के बाद ही ₹100 विजिटिंग/निरीक्षण शुल्क का अनुरोध किया जाएगा।', 'कामगाराने तुमची विनंती स्वीकारल्यानंतरच ₹100 भेट/तपासणी शुल्क आकारले जाईल.');
  String get matchBestAvailableInstantly => _t("We'll match the best available professional instantly.", "हम तुरंत सर्वश्रेष्ठ उपलब्ध पेशेवर से मिलान करेंगे।", "आम्ही त्वरित सर्वोत्तम उपलब्ध व्यावसायिकांशी जुळवू.");
  String get requestedTime6PM => _t('Requested Time: 6:00 PM', 'अनुरोधित समय: 6:00 PM', 'विनंती केलेली वेळ: 6:00 PM');
  String get viewSchedule => _t('View Schedule >', 'अनुसूची देखें >', 'वेळापत्रक पहा >');
  String get greatServiceReview => _t('Great service! Fixed the leak quickly and professionally. Highly recommended.', 'महान सेवा! रिसाव को जल्दी और पेशेवर रूप से ठीक किया। अत्यधिक अनुशंसित।', 'उत्कृष्ट सेवा! गळती त्वरीत आणि व्यावसायिकपणे दुरुस्त केली. अत्यंत शिफारस केलेली.');
  String get veryProfessionalReview => _t('Very professional and completed the work properly.', 'बहुत पेशेवर और काम को ठीक से पूरा किया।', 'खूप व्यावसायिक आणि काम योग्यरित्या पूर्ण केले.');
  String get date20May2025 => _t('20 May 2025', '20 मई 2025', '20 मे 2025');
  String get twoDaysAgo => _t('2 days ago', '2 दिन पहले', '2 दिवसांपूर्वी');
  String get greenParkSocietyPune => _t('Green Park Society, Pune', 'ग्रीन पार्क सोसायटी, पुणे', 'ग्रीन पार्क सोसायटी, पुणे');
  String get from300 => _t('from ₹300', '₹300 से', '₹300 पासून');
  String get viewAll => _t('View All >', 'सभी देखें >', 'सर्व पहा >');
  String get viewAllReviewsArrow => _t('View All Reviews→', 'सभी समीक्षाएं देखें→', 'सर्व पुनरावलोकने पहा→');
  String get chooseWorker => _t('Choose Worker', 'वर्कर चुनें', 'कामगार निवडा');
"""

def append_strings():
    with open(r"c:\SIH-App\lib\l10n\customer_strings.dart", "r", encoding="utf-8") as f:
        content = f.read()
    
    # insert before the final closing brace
    # the last method is _t
    insert_pos = content.rfind("String _t(")
    
    new_content = content[:insert_pos] + NEW_STRINGS_DART + "\n  " + content[insert_pos:]
    with open(r"c:\SIH-App\lib\l10n\customer_strings.dart", "w", encoding="utf-8") as f:
        f.write(new_content)
        
def process_files():
    files = [
        r"c:\SIH-App\lib\features\customer\views\ai_recommended_workers_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\ai_worker_matching_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\choose_worker_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\worker_details_screen.dart",
        r"c:\SIH-App\lib\features\customer\views\worker_profile_screen.dart"
    ]
    
    for filepath in files:
        if not os.path.exists(filepath):
            continue
        with open(filepath, 'r', encoding='utf-8') as f:
            content = f.read()
            
        original = content
        
        IMPORT_LINE = "import '../../../l10n/language_provider.dart';"
        if IMPORT_LINE not in content:
            content = content.replace("import 'package:flutter/material.dart';", f"import 'package:flutter/material.dart';\n{IMPORT_LINE}")
        
        # We need to process from the longest to shortest string to avoid partial matches
        sorted_items = sorted(REPLACEMENTS.items(), key=lambda x: len(x[0]), reverse=True)
        
        for k, v in sorted_items:
            # First handle Text( ) calls
            # k is already formatted like "'Something'" or "'\$exp'"
            
            # Escape regex characters in k, EXCEPT for regex syntax we might want.
            # But k is literally a dart string, we just want to replace the whole `Text('...')` with `Text(v)`
            # OR just the string itself inside hintText.
            
            # Simple replace is safer if we just replace the EXACT text block
            content = content.replace(f"Text({k}", f"Text({v}")
            content = content.replace(f"hintText: {k}", f"hintText: {v}")
            content = content.replace(f"labelText: {k}", f"labelText: {v}")
            content = content.replace(f"_buildSectionTitle({k}", f"_buildSectionTitle({v}")
            
            # For Text(
            #     '...'
            for sp in [4, 6, 8, 10, 12, 14, 16, 18, 20]:
                spaces = " " * sp
                content = content.replace(f"Text(\n{spaces}{k},", f"Text(\n{spaces}{v},")
                content = content.replace(f"Text(\r\n{spaces}{k},", f"Text(\r\n{spaces}{v},")
                
        if content != original:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content)
            print(f"Updated {os.path.basename(filepath)}")

if __name__ == "__main__":
    append_strings()
    process_files()
