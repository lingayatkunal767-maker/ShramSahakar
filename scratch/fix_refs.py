fix_str = """
  String get serviceElectricianName => _t('Electrician', 'इलेक्ट्रीशियन', 'इलेक्ट्रीशियन');
  String get serviceCarpenterName => _t('Carpenter', 'बढ़ई', 'सुतार');
  String get serviceOtherName => _t('Other', 'अन्य', 'इतर');
"""

with open('lib/l10n/customer_strings.dart', 'r', encoding='utf-8') as f:
    c = f.read()

c = c.replace("case 'Electrician': return electrician;", "case 'Electrician': return serviceElectricianName;")
c = c.replace("case 'Carpenter': return carpenter;", "case 'Carpenter': return serviceCarpenterName;")
c = c.replace("case 'Other': return other;", "case 'Other': return serviceOtherName;")

lines = c.split('\\n')
for i in range(len(lines)-1, -1, -1):
    if lines[i].strip() == '}':
        lines.insert(i, fix_str)
        break

with open('lib/l10n/customer_strings.dart', 'w', encoding='utf-8') as f:
    f.write('\\n'.join(lines))
