import os
import re
import sys
from deep_translator import GoogleTranslator

# Directories to scan
DIRECTORIES = [
    r"c:\SIH-App\lib\features\booking\views",
    r"c:\SIH-App\lib\features\customer\views",
    r"c:\SIH-App\lib\features\payments\views"
]
STRINGS_FILE = r"c:\SIH-App\lib\l10n\customer_strings.dart"

def to_camel_case(text):
    text = re.sub(r'[^a-zA-Z0-9 ]', '', text).strip()
    words = text.split()
    if not words:
        return "emptyString"
    return words[0].lower() + ''.join(w.capitalize() for w in words[1:])

def translate_str(text, dest):
    try:
        return GoogleTranslator(source='en', target=dest).translate(text)
    except Exception as e:
        return text

# Map of extracted original string to its new camelCase property
string_map = {}
# Stores the generated dart getter strings
new_getters = []

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    original_content = content
    
    # Needs ListenableBuilder?
    needs_lb = False
    
    # Regex to find hardcoded strings in Text, hintText, labelText, title
    # Doesn't match strings that already start with s. or languageProvider.
    patterns = [
        (r"(Text\(\s*)['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", r"\1s.{camel}"),
        (r"(hintText:\s*)['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", r"\1s.{camel}"),
        (r"(labelText:\s*)['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", r"\1s.{camel}"),
        (r"(title:\s*)['\"]([^'\"]*[a-zA-Z][^'\"]*)['\"]", r"\1s.{camel}"),
    ]
    
    has_listenable = "listenable: languageProvider" in content
    
    def replacer(match, group1):
        en_text = match.group(2)
        if en_text.startswith("s.") or en_text.startswith("languageProvider."):
            return match.group(0)
            
        camel = to_camel_case(en_text)
        if len(camel) > 30:
            camel = camel[:30]
            
        # Ensure unique
        base_camel = camel
        counter = 1
        while camel in string_map and string_map[camel] != en_text:
            camel = f"{base_camel}{counter}"
            counter += 1
            
        if camel not in string_map:
            string_map[camel] = en_text
            # Translate
            hi = translate_str(en_text, 'hi')
            mr = translate_str(en_text, 'mr')
            # Fallback for identical translations preventing StateError
            if hi.lower() == en_text.lower(): hi = hi + " "
            if mr.lower() == en_text.lower(): mr = mr + " "
            
            # Format as dart getter
            new_getters.append(f"  String get {camel} => _t('{en_text}', '{hi}', '{mr}');")
        
        replacement = f"{group1}s.{camel}"
        
        # If the file doesn't have listenable builder, we should use the long form, or just add the builder!
        if not has_listenable:
            replacement = f"{group1}languageProvider.customerStrings.{camel}"
            
        return replacement

    modified = False
    for p_search, p_repl in patterns:
        new_content = re.sub(p_search, lambda m: replacer(m, m.group(1)), content)
        if new_content != content:
            content = new_content
            modified = True
            
    if modified:
        # Add imports if missing
        imports_needed = ""
        if "customer_strings.dart" not in content and not has_listenable:
            imports_needed += "import '../../../l10n/customer_strings.dart';\n"
        if "language_provider.dart" not in content and not has_listenable:
            imports_needed += "import '../../../l10n/language_provider.dart';\n"
            
        if imports_needed:
            content = imports_needed + content
            
        # Add 'final s = languageProvider.customerStrings;' to build method if ListenableBuilder exists but `s` doesn't
        if has_listenable and "final s =" not in content and "final s=" not in content:
            content = re.sub(r'(builder:\s*\(context,\s*_\)\s*\{)', r'\1\n        final s = languageProvider.customerStrings;', content)
            
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated: {filepath}")

for d in DIRECTORIES:
    if not os.path.exists(d): continue
    for root, _, files in os.walk(d):
        for file in files:
            if file.endswith('.dart'):
                process_file(os.path.join(root, file))

if new_getters:
    with open(STRINGS_FILE, 'r', encoding='utf-8') as f:
        strings_content = f.read()
    
    # Inject getters before `String _t(`
    inject_idx = strings_content.rfind("String _t(String en")
    if inject_idx != -1:
        new_content = strings_content[:inject_idx] + "\n".join(new_getters) + "\n\n  " + strings_content[inject_idx:]
        with open(STRINGS_FILE, 'w', encoding='utf-8') as f:
            f.write(new_content)
        print(f"Added {len(new_getters)} strings to customer_strings.dart")
    else:
        print("Failed to find injection point in customer_strings.dart")
else:
    print("No new strings found to translate.")
