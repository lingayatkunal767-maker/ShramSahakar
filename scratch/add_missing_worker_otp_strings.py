import os

auth_strings_path = r'c:\SIH-App\lib\l10n\auth_strings.dart'
with open(auth_strings_path, 'r', encoding='utf-8') as f:
    content = f.read()

new_strings = """
  // Worker Login OTP Additional
  String get workerGuild => languageCode == 'hi' ? 'कार्यकर्ता गिल्ड' : (languageCode == 'mr' ? 'कामगार गिल्ड' : 'WORKER GUILD');
  String get enter6DigitOtp => languageCode == 'hi' ? 'पर भेजा गया 6-अंकीय OTP दर्ज करें' : (languageCode == 'mr' ? 'वर पाठवलेला 6-अंकी OTP प्रविष्ट करा' : 'Enter the 6-digit OTP sent to');
  String get resendOtp => languageCode == 'hi' ? 'OTP पुनः भेजें' : (languageCode == 'mr' ? 'OTP पुन्हा पाठवा' : 'Resend OTP');
  String get didNotReceiveCode => languageCode == 'hi' ? 'कोड नहीं मिला? ' : (languageCode == 'mr' ? 'कोड मिळाला नाही? ' : 'Didn\\'t receive code? ');
  String get cooperativeSocietyVer => languageCode == 'hi' ? 'सहकारी समिति शासन प्रणाली • संस्करण 2.4' : (languageCode == 'mr' ? 'सहकारी संस्था प्रशासन प्रणाली • आवृत्ती 2.4' : 'Cooperative Society Governance System • Ver. 2.4');
"""
new_strings = new_strings.replace('\\n', '\\n')

insert_idx = content.rfind('}')
if insert_idx != -1:
    content = content[:insert_idx] + new_strings + content[insert_idx:]

with open(auth_strings_path, 'w', encoding='utf-8') as f:
    f.write(content)
print("Updated auth_strings.dart")
