import re

with open('lib/l10n/customer_strings.dart', 'r', encoding='utf-8') as f:
    lines = f.readlines()

seen_getters = set()
new_lines = []

getter_pattern = re.compile(r'^\s*String\s+get\s+([a-zA-Z0-9_]+)\s*=>')

for line in lines:
    match = getter_pattern.search(line)
    if match:
        getter_name = match.group(1)
        if getter_name in seen_getters:
            print(f"Removing duplicate getter: {getter_name}")
            continue
        else:
            seen_getters.add(getter_name)
    new_lines.append(line)

with open('lib/l10n/customer_strings.dart', 'w', encoding='utf-8') as f:
    f.writelines(new_lines)
