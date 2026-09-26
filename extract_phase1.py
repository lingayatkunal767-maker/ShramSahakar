import os, re
import json
import sys

sys.stdout.reconfigure(encoding='utf-8')

files = [
    r"c:\SIH-App\lib\features\customer\views\ai_recommended_workers_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\ai_worker_matching_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\choose_worker_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\worker_details_screen.dart",
    r"c:\SIH-App\lib\features\customer\views\worker_profile_screen.dart"
]

all_strings = set()

for filepath in files:
    if not os.path.exists(filepath):
        print(f"Not found: {filepath}")
        continue
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
        
    # Match Text('...')
    texts = re.findall(r"Text\(\s*'([^']*)'", content)
    for t in texts:
        if t.strip() != "":
            all_strings.add(t)
            
    texts2 = re.findall(r'Text\(\s*"([^"]*)"', content)
    for t in texts2:
        if t.strip() != "":
            all_strings.add(t)
            
    # Match hintText: '...'
    hints = re.findall(r"hintText:\s*'([^']*)'", content)
    for h in hints:
        if h.strip() != "":
            all_strings.add(h)
            
    # Match labelText: '...'
    labels = re.findall(r"labelText:\s*'([^']*)'", content)
    for l in labels:
        if l.strip() != "":
            all_strings.add(l)

    # _buildSectionTitle('...')
    sections = re.findall(r"_buildSectionTitle\(\s*'([^']*)'", content)
    for s in sections:
        if s.strip() != "":
            all_strings.add(s)

print("Found Strings:")
for i, s in enumerate(sorted(list(all_strings))):
    print(f"{i}: {s}")
