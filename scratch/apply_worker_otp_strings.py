import os

def apply_worker_otp_strings():
    path = r'c:\SIH-App\lib\features\auth\views\worker_login_otp_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import '../../home/views/worker_home_screen.dart';",
            "import '../../home/views/worker_home_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    if 'ListenableBuilder(' not in content:
        content = content.replace(
            "return Scaffold(",
            "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold("
        )
        
        close_target = "      ),\n    );\n  }\n}"
        if close_target in content:
            content = content.replace(
                close_target,
                "      ),\n    );\n      },\n    );\n  }\n}"
            )
        else:
            print("COULD NOT FIND CLOSE TARGET")

    content = content.replace("'SERVICES'", "strings.services.toUpperCase()")
    content = content.replace("'WORKER GUILD'", "strings.workerGuild")
    content = content.replace("'Worker Login Verification'", "strings.workerLoginVerification")
    content = content.replace("'Verify Your Login'", "strings.verifyYourLogin")
    content = content.replace("'Enter the 6-digit OTP sent to'", "strings.enter6DigitOtp")
    content = content.replace("'Resend OTP'", "strings.resendOtp")
    content = content.replace("'Verify & Login'", "strings.verifyAndLogin")
    content = content.replace("'Didn\\'t receive code? '", "strings.didNotReceiveCode")
    content = content.replace("'Cooperative Society Governance System • Ver. 2.4'", "strings.cooperativeSocietyVer")
    content = content.replace("'Cooperative Society Governance System  Ver. 2.4'", "strings.cooperativeSocietyVer")
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Fixed worker_login_otp_screen.dart")

if __name__ == "__main__":
    apply_worker_otp_strings()
