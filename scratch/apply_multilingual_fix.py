import os
import re

def apply_router():
    path = r'c:\SIH-App\lib\app\routes\app_router.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import '../../features/auth/views/welcome_view.dart';",
        "import '../../features/auth/views/language_screen.dart';"
    )
    content = content.replace(
        "builder: (context, state) => const WelcomeView(),",
        "builder: (context, state) => const LanguageScreen(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Updated app_router.dart")

def apply_language_screen():
    path = r'c:\SIH-App\lib\features\auth\views\language_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import 'role_selection_screen.dart';",
        "import 'welcome_view.dart';"
    )
    content = content.replace(
        "builder: (context) => const RoleSelectionScreen(),",
        "builder: (context) => const WelcomeView(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Updated language_screen.dart")

def apply_welcome_view():
    path = r'c:\SIH-App\lib\features\auth\views\welcome_view.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import 'language_screen.dart';",
        "import 'role_selection_screen.dart';"
    )
    content = content.replace(
        "builder: (context) => const LanguageScreen(),",
        "builder: (context) => const RoleSelectionScreen(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Updated welcome_view.dart")

def apply_worker_details():
    path = r'c:\SIH-App\lib\features\auth\views\worker_personal_details_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import 'worker_otp_verification_screen.dart';",
            "import 'worker_otp_verification_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    # Wrap in ListenableBuilder
    if 'ListenableBuilder(' not in content:
        content = content.replace(
            "return Scaffold(",
            "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold("
        )
        # Close ListenableBuilder
        idx = content.rfind('    );')
        if idx != -1:
            content = content[:idx] + "    );\n      },\n    );\n  }\n}"
            content = content[:content.rfind('  }')] # remove the extra '}' we just messed up, wait this is brittle.
            pass

    # Actually let's just do a manual string replace for ListenableBuilder wrap
    content = re.sub(r'return Scaffold\(', r'return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold(', content)
    content = re.sub(r'    \);\n  }\n}\n?', r'    );\n      },\n    );\n  }\n}', content)
    
    # Replace strings
    content = content.replace("'VERIFICATION FLOW'", "strings.verificationFlow")
    content = content.replace("'Step 2 of 3'", "strings.step2Of3")
    content = content.replace("'Your Personal Details'", "strings.yourPersonalDetails")
    content = content.replace("'Confirm your details to create your Worker account.'", "strings.confirmDetailsToCreate")
    content = content.replace("'Membership Verified'", "strings.membershipVerified")
    content = content.replace("'Satara Labour Cooperative Society'", "strings.sataraLabourSociety")
    content = content.replace("'Affiliated Unit #412'", "strings.affiliatedUnit412")
    content = content.replace("'Official Registry'", "strings.officialRegistry")
    content = content.replace("'SOCIETY RECORD MATCH'", "strings.societyRecordMatch")
    content = content.replace("'Verified from Cooperative'", "strings.verifiedFromCooperative")
    content = content.replace("'Full Name'", "strings.fullName")
    content = content.replace("'Rajesh Kumar'", "strings.rajeshKumar")
    content = content.replace("'Date of Birth'", "strings.dateOfBirth")
    content = content.replace("'01 Jan 1985'", "strings.jan11985")
    content = content.replace("'Gender'", "strings.gender")
    content = content.replace("'Male'", "strings.male")
    content = content.replace("'Blood Group'", "strings.bloodGroup")
    content = content.replace("'O+'", "strings.oPositive")
    content = content.replace("'Additional Details'", "strings.additionalDetails")
    content = content.replace("'Please provide your current address and email to complete your profile.'", "strings.provideAddressEmail")
    content = content.replace("'Complete Address'", "strings.completeAddress")
    content = content.replace("'Enter your current address'", "strings.enterCurrentAddress")
    content = content.replace("'Email Address (Optional)'", "strings.emailAddressOptional")
    content = content.replace("'Enter your email address'", "strings.enterEmailAddress")
    content = content.replace("'Finish Setup'", "strings.finishSetup")
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Updated worker_personal_details_screen.dart")

def apply_worker_account_created():
    path = r'c:\SIH-App\lib\features\auth\views\worker_account_created_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import 'login_screen.dart';",
            "import 'login_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    content = re.sub(r'return Scaffold\(', r'return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold(', content)
    content = re.sub(r'    \);\n  }\n}\n?', r'    );\n      },\n    );\n  }\n}', content)
    
    # Replace strings
    content = content.replace("'Account Created Successfully!'", "strings.accountCreatedSuccessfully")
    content = content.replace("'Welcome to the Guild, Rajesh. Your Worker profile is active and verified.'", "strings.welcomeToGuild")
    content = content.replace("'WHAT HAPPENS NEXT?'", "strings.whatHappensNext")
    content = content.replace("'Find jobs nearby'", "strings.findJobsNearby")
    content = content.replace("'Get work requests from verified customers.'", "strings.findJobsNearbyDesc")
    content = content.replace("'Secure payments'", "strings.securePayments")
    content = content.replace("'Get paid directly to bank for your work.'", "strings.securePaymentsDesc")
    content = content.replace("'Society benefits'", "strings.societyBenefits")
    content = content.replace("'Access welfare programs like pension & insurance.'", "strings.societyBenefitsDesc")
    content = content.replace("'Go to Dashboard'", "strings.goToDashboard")
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Updated worker_account_created_screen.dart")

if __name__ == "__main__":
    apply_router()
    apply_language_screen()
    apply_welcome_view()
    apply_worker_details()
    apply_worker_account_created()
