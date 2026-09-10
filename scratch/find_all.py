import os
import re
import json

directory = r'C:\SIH-App\lib\features\worker\views'
out_file = r'C:\SIH-App\scratch\found_strings.txt'

files = [
    r"C:\SIH-App\lib\features\worker\views\worker_arrived_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_complete_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_completed_job_details_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_emergency_request_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_enroute_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_estimate_approval_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_estimate_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_in_progress_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_reschedule_screen.dart",
    r"C:\SIH-App\lib\features\worker\views\worker_transaction_details_screen.dart",
    r"C:\SIH-App\lib\features\home\views\worker_emergency_screen.dart"
]

all_hardcoded = {}

for filepath in files:
    if not os.path.exists(filepath): continue
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    lines = content.split('\n')
    hardcoded = []
    for i, line in enumerate(lines):
        line_strip = line.strip()
        if line_strip.startswith('import ') or line_strip.startswith('//'):
            continue
            
        # exclude lines that already use s. or languageProvider
        if 'languageProvider.strings.' in line or 's.' in line:
            # We will ignore these ONLY if there's no single quotes?
            # Actually, let's just extract all string literals in Text/label/title/tooltip
            pass
            
        matches = re.findall(r"Text\(\s*['\"](.*?)['\"]\s*[,)]", line)
        for m in matches:
            if not m.startswith('$') and len(m) > 1:
                hardcoded.append((i+1, m))
                
        spans = re.findall(r"text:\s*['\"](.*?)['\"]\s*[,)]", line)
        for m in spans:
            if not m.startswith('$') and len(m) > 1:
                hardcoded.append((i+1, m))
                
        labels = re.findall(r"label:\s*['\"](.*?)['\"]\s*[,)]", line)
        for m in labels:
            if not m.startswith('$') and len(m) > 1:
                hardcoded.append((i+1, m))
                
        titles = re.findall(r"title:\s*['\"](.*?)['\"]\s*[,)]", line)
        for m in titles:
            if not m.startswith('$') and len(m) > 1:
                hardcoded.append((i+1, m))
                
    if hardcoded:
        all_hardcoded[filepath] = hardcoded

with open(r'C:\SIH-App\scratch\extraction_11.json', 'w', encoding='utf-8') as f:
    json.dump(all_hardcoded, f, ensure_ascii=False, indent=2)

print("Done")
