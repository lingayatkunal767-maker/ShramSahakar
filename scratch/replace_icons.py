import os

features = {
    'booking_tracking_screen.dart': 'booking_tracking',
    'estimate_review_screen.dart': 'estimate_review',
    'inspection_in_progress_screen.dart': 'inspection_in_progress',
    'manual_invoice_screen.dart': 'manual_invoice',
    'payment_success_screen.dart': 'payment_success',
    'rate_review_screen.dart': 'rate_review',
    'service_in_progress_screen.dart': 'service_in_progress',
    'work_completed_screen.dart': 'work_completed'
}

for filename, feature_key in features.items():
    filepath = os.path.join('lib', 'features', 'customer', 'views', filename)
    if not os.path.exists(filepath): continue
    
    with open(filepath, 'r', encoding='utf-8') as f:
        c = f.read()
    
    # 1. Add import if not exists
    import_stmt = "import 'package:sih_app/core/services/voice_navigation_service.dart';"
    if import_stmt not in c:
        c = c.replace("import 'package:flutter/material.dart';", f"import 'package:flutter/material.dart';\n{import_stmt}")

    # 2. Replace the Icon(Icons.mic) Container
    old_container = "Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle), child: const Icon(Icons.mic, color: Colors.white, size: 24))"
    
    new_container = f"GestureDetector(onTap: () => VoiceNavigationService.instance.speakFeature('{feature_key}'), child: Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle), child: const Icon(Icons.record_voice_over, color: Colors.white, size: 24)))"
    
    if old_container in c:
        c = c.replace(old_container, new_container)
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(c)
        print(f'Updated {filename}')
    else:
        # Fallback if there's slightly different formatting
        if 'Icons.mic' in c:
            print(f'Missed {filename}, has Icons.mic but pattern not matched')
