import 'dart:io';

void main() {
  final file = File('lib/l10n/worker_strings.dart');
  final lines = file.readAsLinesSync();
  final outLines = <String>[];
  
  final seenKeys = <String>{};
  bool skipping = false;
  
  for (var line in lines) {
    if (skipping) {
      if (line.contains(';')) {
        skipping = false;
      }
      continue;
    }
    
    final match = RegExp(r'^\s*String get ([a-zA-Z0-9_]+)\s*(?:=>|{)').firstMatch(line);
    if (match != null) {
      final key = match.group(1)!;
      if (seenKeys.contains(key)) {
        skipping = !line.contains(';');
        continue; // Skip this line
      }
      seenKeys.add(key);
    }
    
    outLines.add(line);
  }
  
  file.writeAsStringSync(outLines.join('\n') + '\n');
  print('Removed duplicate getters. Total unique getters: ${seenKeys.length}');
}
