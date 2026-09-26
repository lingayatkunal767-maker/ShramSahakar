import os
import re
import io
import sys

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

directories = [
    r"c:\SIH-App\lib\features\booking\views",
    r"c:\SIH-App\lib\features\customer\views",
    r"c:\SIH-App\lib\features\payments\views"
]

def find_hardcoded_strings(filepath):
    hardcoded = []
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Exclude anything that's inside _t( ) or s.something
    text_matches = re.findall(r"Text\(\s*['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]\s*[,)]", content)
    hint_matches = re.findall(r"hintText:\s*['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", content)
    label_matches = re.findall(r"labelText:\s*['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", content)
    title_matches = re.findall(r"title:\s*['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", content)
    label2_matches = re.findall(r"label:\s*['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", content)
    
    for m in text_matches + hint_matches + label_matches + title_matches + label2_matches:
        if re.search(r'[a-zA-Z]', m) and not m.startswith('s.'):
            hardcoded.append(m)
            
    has_listenable = "listenable: languageProvider" in content or "listenable: languageProvider" in content
    
    return hardcoded, has_listenable

if os.path.exists(directories[2]):
    pass
else:
    directories = directories[:2]

for d in directories:
    for root, _, files in os.walk(d):
        for file in files:
            if file.endswith('.dart'):
                filepath = os.path.join(root, file)
                strings, has_listenable = find_hardcoded_strings(filepath)
                if strings or not has_listenable:
                    print(f"--- {file} ---")
                    if not has_listenable:
                        print("MISSING ListenableBuilder!")
                    for s in set(strings):
                        print(f"  \"{s}\"")

