import re
import io
import sys

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

with open(r'c:\SIH-App\lib\l10n\customer_strings.dart', 'r', encoding='utf-8') as f:
    content = f.read()

# Look for _t('abc', 'abc', 'abc') or _t("abc", "abc", "abc")
matches = re.findall(r"_t\(\s*['\"](.*?)['\"]\s*,\s*['\"](.*?)['\"]\s*,", content)
identical = []
for en, hi in matches:
    if en == hi:
        identical.append(en)

for word in identical:
    print(word)
