import re
import sys

filepath = r"c:\SIH-App\lib\l10n\customer_strings.dart"

with open(filepath, 'r', encoding='utf-8') as f:
    lines = f.readlines()

new_lines = []
seen_keys = set()
duplicates_removed = 0

pattern = re.compile(r'^\s*String\s+(?:get\s+)?([a-zA-Z0-9_]+)(?:\(.*\))?\s*=>')

for line in lines:
    match = pattern.match(line)
    if match:
        key = match.group(1)
        if key in seen_keys:
            duplicates_removed += 1
            # Skip this line and any continuation lines if they exist for this property
            # Actually, most translations are 1-liners or 2-liners. Wait, how are they formatted?
            # They might be split over lines.
            pass
        else:
            seen_keys.add(key)
            new_lines.append(line)
    else:
        # If the previous line was skipped and this is a continuation, we shouldn't append it.
        # But wait, it's safer to reconstruct the file by collecting full AST or just using a state machine.
        pass

# A safer approach is to group lines by statements.
statements = []
current_statement = []
for line in lines:
    current_statement.append(line)
    if line.strip().endswith(';'):
        statements.append("".join(current_statement))
        current_statement = []
    elif line.strip() == '}':
        statements.append("".join(current_statement))
        current_statement = []
        
# Now process statements
final_statements = []
for stmt in statements:
    match = re.search(r'String\s+(?:get\s+)?([a-zA-Z0-9_]+)(?:\(.*?\))?\s*=>', stmt)
    if match:
        key = match.group(1)
        if key in seen_keys:
            duplicates_removed += 1
            continue
        else:
            seen_keys.add(key)
            final_statements.append(stmt)
    else:
        final_statements.append(stmt)

with open(filepath, 'w', encoding='utf-8') as f:
    for stmt in final_statements:
        f.write(stmt)

print(f"Removed {duplicates_removed} duplicate keys.")
