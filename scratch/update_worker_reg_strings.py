import json
import re

auth_strings_path = r'c:\SIH-App\lib\l10n\auth_strings.dart'

with open(auth_strings_path, 'r', encoding='utf-8') as f:
    content = f.read()

new_strings = """
  // Worker Registration
  String get verificationFlow => languageCode == 'hi' ? 'सत्यापन प्रक्रिया' : (languageCode == 'mr' ? 'पडताळणी प्रक्रिया' : 'VERIFICATION FLOW');
  String get step2Of3 => languageCode == 'hi' ? 'चरण 2 का 3' : (languageCode == 'mr' ? '३ पैकी २री पायरी' : 'Step 2 of 3');
  String get yourPersonalDetails => languageCode == 'hi' ? 'आपका व्यक्तिगत विवरण' : (languageCode == 'mr' ? 'तुमचे वैयक्तिक तपशील' : 'Your Personal Details');
  String get confirmDetailsToCreate => languageCode == 'hi' ? 'अपना कार्यकर्ता खाता बनाने के लिए अपने विवरण की पुष्टि करें।' : (languageCode == 'mr' ? 'तुमचे कामगार खाते तयार करण्यासाठी तुमच्या तपशीलांची पुष्टी करा.' : 'Confirm your details to create your Worker account.');
  String get membershipVerified => languageCode == 'hi' ? 'सदस्यता सत्यापित' : (languageCode == 'mr' ? 'सदस्यत्व सत्यापित' : 'Membership Verified');
  String get sataraLabourSociety => languageCode == 'hi' ? 'सतारा श्रम सहकारी सोसायटी' : (languageCode == 'mr' ? 'सातारा मजूर सहकारी संस्था' : 'Satara Labour Cooperative Society');
  String get affiliatedUnit412 => languageCode == 'hi' ? 'संबद्ध इकाई #412' : (languageCode == 'mr' ? 'संलग्न युनिट #412' : 'Affiliated Unit #412');
  String get officialRegistry => languageCode == 'hi' ? 'आधिकारिक रजिस्ट्री' : (languageCode == 'mr' ? 'अधिकृत नोंदणी' : 'Official Registry');
  String get societyRecordMatch => languageCode == 'hi' ? 'सोसायटी रिकॉर्ड मैच' : (languageCode == 'mr' ? 'सोसायटी रेकॉर्ड जुळणी' : 'SOCIETY RECORD MATCH');
  String get verifiedFromCooperative => languageCode == 'hi' ? 'सहकारी संस्था से सत्यापित' : (languageCode == 'mr' ? 'सहकारी संस्थेकडून सत्यापित' : 'Verified from Cooperative');
  String get fullName => languageCode == 'hi' ? 'पूरा नाम' : (languageCode == 'mr' ? 'पूर्ण नाव' : 'Full Name');
  String get rajeshKumar => languageCode == 'hi' ? 'राजेश कुमार' : (languageCode == 'mr' ? 'राजेश कुमार' : 'Rajesh Kumar');
  String get dateOfBirth => languageCode == 'hi' ? 'जन्म तिथि' : (languageCode == 'mr' ? 'जन्मतारीख' : 'Date of Birth');
  String get jan11985 => languageCode == 'hi' ? '01 जन 1985' : (languageCode == 'mr' ? '०१ जाने १९८५' : '01 Jan 1985');
  String get gender => languageCode == 'hi' ? 'लिंग' : (languageCode == 'mr' ? 'लिंग' : 'Gender');
  String get male => languageCode == 'hi' ? 'पुरुष' : (languageCode == 'mr' ? 'पुरुष' : 'Male');
  String get bloodGroup => languageCode == 'hi' ? 'रक्त समूह' : (languageCode == 'mr' ? 'रक्तगट' : 'Blood Group');
  String get oPositive => languageCode == 'hi' ? 'O+' : (languageCode == 'mr' ? 'O+' : 'O+');
  String get additionalDetails => languageCode == 'hi' ? 'अतिरिक्त विवरण' : (languageCode == 'mr' ? 'अतिरिक्त तपशील' : 'Additional Details');
  String get provideAddressEmail => languageCode == 'hi' ? 'कृपया अपनी प्रोफ़ाइल पूरी करने के लिए अपना वर्तमान पता और ईमेल प्रदान करें।' : (languageCode == 'mr' ? 'कृपया तुमचे प्रोफाइल पूर्ण करण्यासाठी तुमचा वर्तमान पत्ता आणि ईमेल प्रदान करा.' : 'Please provide your current address and email to complete your profile.');
  String get completeAddress => languageCode == 'hi' ? 'पूरा पता' : (languageCode == 'mr' ? 'पूर्ण पत्ता' : 'Complete Address');
  String get enterCurrentAddress => languageCode == 'hi' ? 'अपना वर्तमान पता दर्ज करें' : (languageCode == 'mr' ? 'तुमचा वर्तमान पत्ता प्रविष्ट करा' : 'Enter your current address');
  String get emailAddressOptional => languageCode == 'hi' ? 'ईमेल पता (वैकल्पिक)' : (languageCode == 'mr' ? 'ईमेल पत्ता (पर्यायी)' : 'Email Address (Optional)');
  String get enterEmailAddress => languageCode == 'hi' ? 'अपना ईमेल पता दर्ज करें' : (languageCode == 'mr' ? 'तुमचा ईमेल पत्ता प्रविष्ट करा' : 'Enter your email address');
  String get finishSetup => languageCode == 'hi' ? 'सेटअप पूरा करें' : (languageCode == 'mr' ? 'सेटअप पूर्ण करा' : 'Finish Setup');

  // Account Created
  String get accountCreatedSuccessfully => languageCode == 'hi' ? 'खाता सफलतापूर्वक बनाया गया!' : (languageCode == 'mr' ? 'खाते यशस्वीरित्या तयार केले!' : 'Account Created Successfully!');
  String get welcomeToGuild => languageCode == 'hi' ? 'गिल्ड में आपका स्वागत है, राजेश। आपका कार्यकर्ता प्रोफ़ाइल सक्रिय और सत्यापित है।' : (languageCode == 'mr' ? 'गिल्डमध्ये आपले स्वागत आहे, राजेश. तुमचे कामगार प्रोफाइल सक्रिय आणि सत्यापित आहे.' : 'Welcome to the Guild, Rajesh. Your Worker profile is active and verified.');
  String get whatHappensNext => languageCode == 'hi' ? 'आगे क्या होगा?' : (languageCode == 'mr' ? 'पुढे काय होणार?' : 'WHAT HAPPENS NEXT?');
  String get findJobsNearby => languageCode == 'hi' ? 'आसपास नौकरियाँ खोजें' : (languageCode == 'mr' ? 'जवळपास नोकऱ्या शोधा' : 'Find jobs nearby');
  String get findJobsNearbyDesc => languageCode == 'hi' ? 'सत्यापित ग्राहकों से काम के अनुरोध प्राप्त करें।' : (languageCode == 'mr' ? 'सत्यापित ग्राहकांकडून कामाच्या विनंत्या प्राप्त करा.' : 'Get work requests from verified customers.');
  String get securePayments => languageCode == 'hi' ? 'सुरक्षित भुगतान' : (languageCode == 'mr' ? 'सुरक्षित पेमेंट' : 'Secure payments');
  String get securePaymentsDesc => languageCode == 'hi' ? 'अपने काम के लिए सीधे बैंक खाते में भुगतान प्राप्त करें।' : (languageCode == 'mr' ? 'तुमच्या कामासाठी थेट बँक खात्यात पैसे मिळवा.' : 'Get paid directly to bank for your work.');
  String get societyBenefits => languageCode == 'hi' ? 'सोसायटी लाभ' : (languageCode == 'mr' ? 'सोसायटी लाभ' : 'Society benefits');
  String get societyBenefitsDesc => languageCode == 'hi' ? 'पेंशन और बीमा जैसे कल्याणकारी कार्यक्रमों तक पहुँच।' : (languageCode == 'mr' ? 'पेन्शन आणि विमा यासारख्या कल्याणकारी कार्यक्रमांमध्ये प्रवेश.' : 'Access welfare programs like pension & insurance.');
  String get goToDashboard => languageCode == 'hi' ? 'डैशबोर्ड पर जाएँ' : (languageCode == 'mr' ? 'डॅशबोर्डवर जा' : 'Go to Dashboard');
"""

# Insert new_strings before the last closing brace
insert_idx = content.rfind('}')
if insert_idx != -1:
    content = content[:insert_idx] + new_strings + content[insert_idx:]

with open(auth_strings_path, 'w', encoding='utf-8') as f:
    f.write(content)
print("Updated auth_strings.dart")
