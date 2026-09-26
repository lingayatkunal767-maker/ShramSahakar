import os

auth_strings_path = r'c:\SIH-App\lib\l10n\auth_strings.dart'
with open(auth_strings_path, 'r', encoding='utf-8') as f:
    content = f.read()

new_strings = """
  // Role Selection (New)
  String get welcomeGreeting => languageCode == 'hi' ? 'स्वागत है! 👋' : (languageCode == 'mr' ? 'स्वागत आहे! 👋' : 'Welcome! 👋');
  String get chooseRoleToGetStarted => languageCode == 'hi' ? 'शुरू करने के लिए अपनी भूमिका चुनें' : (languageCode == 'mr' ? 'सुरू करण्यासाठी तुमची भूमिका निवडा' : 'Choose your role to get started');
  String get customerRoleDesc => languageCode == 'hi' ? 'सेवाएं बुक करें और अपनी आवश्यकताओं को आसानी से प्रबंधित करें' : (languageCode == 'mr' ? 'सेवा बुक करा आणि तुमच्या गरजा सहज व्यवस्थापित करा' : 'Book services and manage your needs easily');
  String get workerRoleDesc => languageCode == 'hi' ? 'नौकरियां खोजें, कौशल बढ़ाएं और बेहतर कमाएं' : (languageCode == 'mr' ? 'नोकऱ्या शोधा, कौशल्ये वाढवा आणि अधिक मिळवा' : 'Find jobs, grow your skills, and earn better');
  String get trustedPlatform => languageCode == 'hi' ? 'विश्वसनीय\\nमंच' : (languageCode == 'mr' ? 'विश्वसनीय\\nव्यासपीठ' : 'Trusted\\nPlatform');
  String get secureSafe => languageCode == 'hi' ? 'सुरक्षित और\\nसलामत' : (languageCode == 'mr' ? 'सुरक्षित आणि\\nसलाम' : 'Secure &\\nSafe');
  String get cooperativeNetwork => languageCode == 'hi' ? 'सहकारी\\nनेटवर्क' : (languageCode == 'mr' ? 'सहकारी\\nनेटवर्क' : 'Cooperative\\nNetwork');
  String get worker => languageCode == 'hi' ? 'कार्यकर्ता' : (languageCode == 'mr' ? 'कामगार' : 'Worker');
"""
new_strings = new_strings.replace('\\n', '\\n')

insert_idx = content.rfind('}')
if insert_idx != -1:
    content = content[:insert_idx] + new_strings + content[insert_idx:]

with open(auth_strings_path, 'w', encoding='utf-8') as f:
    f.write(content)
print("Updated auth_strings.dart")
