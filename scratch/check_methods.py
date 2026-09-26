import os
import re

strings_file = r"c:\SIH-App\lib\l10n\customer_strings.dart"
features_dirs = [r"c:\SIH-App\lib\features\booking", r"c:\SIH-App\lib\features\customer"]

with open(strings_file, "r", encoding="utf-8") as f:
    strings_content = f.read()

defined_methods = set(re.findall(r"String\s+([a-zA-Z0-9_]+)\(.*?\)\s*=>", strings_content))
defined_getters = set(re.findall(r"String\s+get\s+([a-zA-Z0-9_]+)\s*=>", strings_content))

used_methods = set()
for feature_dir in features_dirs:
    for root, _, files in os.walk(feature_dir):
        for file in files:
            if file.endswith(".dart"):
                with open(os.path.join(root, file), "r", encoding="utf-8") as f:
                    content = f.read()
                    matches = re.findall(r"\bs\.([a-zA-Z0-9_]+)\(", content)
                    for m in matches:
                        used_methods.add(m)

print("Methods used but defined as getters:")
for m in used_methods:
    if m in defined_getters:
        print(m)

print("Methods used but completely missing:")
for m in used_methods:
    if m not in defined_getters and m not in defined_methods:
        print(m)
