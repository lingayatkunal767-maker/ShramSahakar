import os
import re

strings_file = r"c:\SIH-App\lib\l10n\customer_strings.dart"
features_dir = r"c:\SIH-App\lib"

with open(strings_file, "r", encoding="utf-8") as f:
    strings_content = f.read()

# Extract all getters
defined_getters = set(re.findall(r"String\s+get\s+([a-zA-Z0-9_]+)\s*=>", strings_content))
defined_methods = set(re.findall(r"String\s+([a-zA-Z0-9_]+)\(.*?\)\s*=>", strings_content))

used_getters = set()
for root, _, files in os.walk(features_dir):
    for file in files:
        if file.endswith(".dart"):
            with open(os.path.join(root, file), "r", encoding="utf-8") as f:
                content = f.read()
                # matches s.something or context.t.something
                matches = re.findall(r"(?:s|context\.t)\.([a-zA-Z0-9_]+)", content)
                for m in matches:
                    used_getters.add(m)

missing = used_getters - defined_getters - defined_methods

# also filter out valid flutter properties like padding, context, size etc just in case `s` is used for something else
builtins = {"size", "padding", "length", "isEmpty", "isNotEmpty", "width", "height", "toString"}
missing = missing - builtins

for m in sorted(missing):
    print(m)
