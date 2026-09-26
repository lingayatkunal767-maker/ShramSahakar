import os

for root, _, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            if "import 'package:latlong2/latlong2.dart';" in content:
                print('Fixing', filepath)
                content = content.replace("import 'package:latlong2/latlong2.dart';", "import 'package:latlong2/latlong.dart';")
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(content)
