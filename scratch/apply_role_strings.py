import os
import re

def fix_role_selection():
    path = r'c:\SIH-App\lib\features\auth\views\role_selection_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if 'language_provider.dart' not in content:
        content = content.replace(
            "import 'worker_login_screen.dart';",
            "import 'worker_login_screen.dart';\nimport '../../../l10n/language_provider.dart';"
        )
    
    if 'ListenableBuilder(' not in content:
        content = content.replace(
            "return Scaffold(",
            "return ListenableBuilder(\n      listenable: languageProvider,\n      builder: (context, _) {\n        final strings = languageProvider.authStrings;\n        return Scaffold("
        )
        
        close_target = "      ),\n    );\n  }\n\n  Widget _buildPremiumRoleCard"
        if close_target in content:
            content = content.replace(
                close_target,
                "      ),\n    );\n      },\n    );\n  }\n\n  Widget _buildPremiumRoleCard"
            )
        else:
            print("COULD NOT FIND CLOSE TARGET")

    content = content.replace("'Welcome! 👋'", "strings.welcomeGreeting")
    content = content.replace("'Choose your role to get started'", "strings.chooseRoleToGetStarted")
    content = content.replace("'Customer'", "strings.customer")
    content = content.replace("'Book services and manage your needs easily'", "strings.customerRoleDesc")
    content = content.replace("'Worker'", "strings.worker")
    content = content.replace("'Find jobs, grow your skills, and earn better'", "strings.workerRoleDesc")
    content = content.replace("'Trusted\\nPlatform'", "strings.trustedPlatform")
    content = content.replace("'Secure &\\nSafe'", "strings.secureSafe")
    content = content.replace("'Cooperative\\nNetwork'", "strings.cooperativeNetwork")

    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Fixed role_selection_screen.dart")

if __name__ == "__main__":
    fix_role_selection()
