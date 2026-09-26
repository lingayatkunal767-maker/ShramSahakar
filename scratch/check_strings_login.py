import re

def find_hardcoded_strings(filepath):
    print(f"--- {filepath} ---")
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    matches = re.findall(r"Text\(\s*['\"]([^'\"]+)['\"]", content)
    for m in matches:
        print(f"Hardcoded: '{m}'")

find_hardcoded_strings(r"c:\SIH-App\lib\features\auth\views\worker_login_otp_screen.dart")
find_hardcoded_strings(r"c:\SIH-App\lib\features\auth\views\worker_membership_verification_screen.dart")
