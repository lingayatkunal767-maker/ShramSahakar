import os
import re

def revert_router():
    path = r'c:\SIH-App\lib\app\routes\app_router.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import '../../features/auth/views/language_screen.dart';",
        "import '../../features/auth/views/welcome_view.dart';"
    )
    content = content.replace(
        "builder: (context, state) => const LanguageScreen(),",
        "builder: (context, state) => const WelcomeView(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

def revert_language_screen():
    path = r'c:\SIH-App\lib\features\auth\views\language_screen.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import 'welcome_view.dart';",
        "import 'role_selection_screen.dart';"
    )
    content = content.replace(
        "builder: (context) => const WelcomeView(),",
        "builder: (context) => const RoleSelectionScreen(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

def revert_welcome_view():
    path = r'c:\SIH-App\lib\features\auth\views\welcome_view.dart'
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.replace(
        "import 'role_selection_screen.dart';",
        "import 'language_screen.dart';"
    )
    content = content.replace(
        "builder: (context) => const RoleSelectionScreen(),",
        "builder: (context) => const LanguageScreen(),"
    )
    
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)

if __name__ == "__main__":
    revert_router()
    revert_language_screen()
    revert_welcome_view()
