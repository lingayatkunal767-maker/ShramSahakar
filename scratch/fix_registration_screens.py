import os

def fix_worker_personal_details():
    path = r'c:\SIH-App\lib\features\auth\views\worker_personal_details_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import 'worker_otp_verification_screen.dart';",
            "import 'worker_otp_verification_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    # Wrap Scaffold with ListenableBuilder properly
    if 'ListenableBuilder(' not in content:
        content = content.replace(
            "return Scaffold(",
            "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold("
        )
        
        # Close ListenableBuilder exactly at the end of build method
        close_target = "      ),\n    );\n  }\n\n  Widget _buildFieldHeader"
        if close_target in content:
            content = content.replace(
                close_target,
                "      ),\n    );\n      },\n    );\n  }\n\n  Widget _buildFieldHeader"
            )
        else:
            print("COULD NOT FIND CLOSE TARGET FOR PERSONAL DETAILS")
    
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
    print("Fixed worker_personal_details_screen.dart")

def fix_worker_account_created():
    path = r'c:\SIH-App\lib\features\auth\views\worker_account_created_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import 'login_screen.dart';",
            "import 'login_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    # Wrap Scaffold with ListenableBuilder properly
    if 'ListenableBuilder(' not in content:
        content = content.replace(
            "return Scaffold(",
            "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold("
        )
        
        # Close ListenableBuilder exactly at the end of build method
        close_target = "      ),\n    );\n  }\n\n  Widget _buildCredentialRow"
        if close_target in content:
            content = content.replace(
                close_target,
                "      ),\n    );\n      },\n    );\n  }\n\n  Widget _buildCredentialRow"
            )
        else:
            print("COULD NOT FIND CLOSE TARGET FOR ACCOUNT CREATED")

    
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
    print("Fixed worker_account_created_screen.dart")

if __name__ == "__main__":
    fix_worker_personal_details()
    fix_worker_account_created()
