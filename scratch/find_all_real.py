import os
import re

directory = r'C:\SIH-App\lib\features\worker\views'

out_file = open(r'C:\SIH-App\scratch\found_real.txt', 'w', encoding='utf-8')

def check_file(filepath):
    if not filepath.endswith('.dart'): return
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Simple strategy: find any '...' or "..." 
    # and if it contains a space or a capital letter, it might be UI text.
    # We ignore standard dart keywords or known non-UI strings.
    
    hardcoded = []
    
    # Regex to capture content inside single or double quotes
    matches = re.finditer(r"(['\"])(.*?)\1", content)
    for m in matches:
        text = m.group(2)
        if len(text) < 2: continue
        if text.startswith('assets/'): continue
        if text.startswith('/'): continue
        if '_' in text and ' ' not in text: continue # probably a key
        if re.match(r'^[a-z][a-zA-Z0-9]*$', text): continue # probably a property name
        if text in ['inter', 'outfit']: continue
        if '{' in text and '}' in text: continue # might be string interpolation, handled poorly by simple regex
        if '\\' in text: continue
        
        # It has spaces or starts with a capital letter
        if ' ' in text or text[0].isupper() or any(c.isdigit() for c in text):
            # Check context: maybe it's already s.something or languageProvider.strings
            # find the line number
            start_idx = m.start()
            line_num = content.count('\n', 0, start_idx) + 1
            # get the line itself
            line = content.split('\n')[line_num - 1].strip()
            
            # Skip if it's already translated or just an import
            if line.startswith('import'): continue
            if 'languageProvider.strings' in line or 's.' in line:
                # Wait, if the line has `s.` it might be `s.someString` but maybe not the string itself
                # But typically we don't mix hardcoded strings and `s.` in the same line unless it's a bug.
                # Actually let's just log it anyway.
                pass
            
            hardcoded.append((line_num, text, line))

    if hardcoded:
        out_file.write(f"\n--- {os.path.basename(filepath)} ---\n")
        # Remove exact duplicates
        seen = set()
        for h in hardcoded:
            if h[1] not in seen:
                out_file.write(f"Line {h[0]}: '{h[1]}' | Context: {h[2]}\n")
                seen.add(h[1])

for root, dirs, files in os.walk(directory):
    for f in files:
        check_file(os.path.join(root, f))
        
out_file.close()
