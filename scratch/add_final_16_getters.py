import os
import re

file_path = r"c:\SIH-App\lib\l10n\customer_strings.dart"

new_getters = """
  String get chooseSocietyForBulkOrder => _t('Choose society for bulk order', 'थोक आदेश के लिए समिति चुनें', 'बल्क ऑर्डरसाठी सोसायटी निवडा');
  String get describeYourWork => _t('Describe your work', 'अपने काम का वर्णन करें', 'तुमच्या कामाचे वर्णन करा');
  String get noEstimationAtThisStage => _t('No estimation at this stage', 'इस स्तर पर कोई अनुमान नहीं', 'या टप्प्यावर कोणताही अंदाज नाही');
  String get popular => _t('Popular', 'लोकप्रिय', 'लोकप्रिय');
  String get purposeExamples => _t('Purpose examples', 'उद्देश्य के उदाहरण', 'उद्ेशाची उदाहरणे');
  String get requestReviewedBySociety => _t('Request reviewed by society', 'समिति द्वारा अनुरोध की समीक्षा की गई', 'सोसायटीने विनंतीचे पुनरावलोकन केले');
  String get searchSocietyNameOrLocation => _t('Search society name or location', 'समिति का नाम या स्थान खोजें', 'सोसायटीचे नाव किंवा स्थान शोधा');
  String get selectCooperativeSociety => _t('Select Cooperative Society', 'सहकारी समिति चुनें', 'सहकारी संस्था निवडा');
  String get societiesProvideTrustedWorkers => _t('Societies provide trusted workers', 'समितियाँ विश्वसनीय कामगार प्रदान करती हैं', 'सोसायट्या विश्वासार्ह कामगार देतात');
  String get tellUsMoreAboutWork => _t('Tell us more about the work', 'हमें काम के बारे में और बताएं', 'आम्हाला कामाबद्दल अधिक सांगा');
  String get whatIsThisBulkServiceRequestFor => _t('What is this bulk service request for?', 'यह थोक सेवा अनुरोध किस लिए है?', 'ही बल्क सेवा विनंती कशासाठी आहे?');
  String get whyChooseASociety => _t('Why choose a society?', 'समिति क्यों चुनें?', 'सोसायटी का निवडायची?');
  String get whyDoWeAskThis => _t('Why do we ask this?', 'हम यह क्यों पूछते हैं?', 'आम्ही हे का विचारतो?');
  String get workPurpose => _t('Work Purpose', 'काम का उद्देश्य', 'कामाचा उद्देश');
  String get workPurposeHelpsCooperativeSociety => _t('Work purpose helps cooperative society', 'काम का उद्देश्य सहकारी समिति की मदद करता है', 'कामाचा उद्देश सहकारी संस्थेला मदत करतो');
  String get workersCount => _t('Workers count', 'कामगारों की संख्या', 'कामगारांची संख्या');
"""

with open(file_path, "r", encoding="utf-8") as f:
    content = f.read()

# Insert before `String _t(String en, String hi, String mr) {`
pattern = r"(\s*String _t\(String en, String hi, String mr\) \{)"
if re.search(pattern, content):
    content = re.sub(pattern, new_getters + r"\1", content, count=1)
    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("Successfully added 16 final missing getters!")
else:
    print("Could not find _t signature to inject before!")
