import os

auth_strings_path = r'c:\SIH-App\lib\l10n\auth_strings.dart'
with open(auth_strings_path, 'r', encoding='utf-8') as f:
    content = f.read()

new_strings = """
  // Worker Login OTP
  String get workerLoginVerification => languageCode == 'hi' ? 'कार्यकर्ता लॉगिन सत्यापन' : (languageCode == 'mr' ? 'कामगार लॉगिन पडताळणी' : 'Worker Login Verification');
  String get verifyYourLogin => languageCode == 'hi' ? 'अपना लॉगिन सत्यापित करें' : (languageCode == 'mr' ? 'तुमचे लॉगिन सत्यापित करा' : 'Verify Your Login');
  String get verifyAndLogin => languageCode == 'hi' ? 'सत्यापित करें और लॉगिन करें' : (languageCode == 'mr' ? 'सत्यापित करा आणि लॉगिन करा' : 'Verify & Login');
"""
new_strings = new_strings.replace('\\n', '\\n')

insert_idx = content.rfind('}')
if insert_idx != -1:
    content = content[:insert_idx] + new_strings + content[insert_idx:]

with open(auth_strings_path, 'w', encoding='utf-8') as f:
    f.write(content)
print("Updated auth_strings.dart")
