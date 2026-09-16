import os
import re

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

    # Add VoiceGuide import
    if "import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';" not in c:
        c = c.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:sih_app/core/widgets/voice_guide_wrapper.dart';")

    old_snippet = f'''GestureDetector(
              onTap: () => VoiceNavigationService.instance.speakFeature('{feature_key}'),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle),
                child: const Icon(Icons.record_voice_over, color: Colors.white, size: 24),
              ),
            )'''

    # A more flexible replace in case spacing differs
    # The previous replace_icons.py made it all one line for most files! Let's check the formatting.
    old_one_liner = f"GestureDetector(onTap: () => VoiceNavigationService.instance.speakFeature('{feature_key}'), child: Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle), child: const Icon(Icons.record_voice_over, color: Colors.white, size: 24)))"

    new_snippet = f'''ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {{
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: '{feature_key}'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('{feature_key}'),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isActive ? Colors.green : const Color(0xFF4B2183), 
                  shape: BoxShape.circle
                ),
                child: Icon(isActive ? Icons.record_voice_over : Icons.voice_over_off, color: Colors.white, size: 24),
              ),
            ),
          ],
        );
      }},
    )'''

    if old_one_liner in c:
        c = c.replace(old_one_liner, new_snippet)
    elif old_snippet in c:
        c = c.replace(old_snippet, new_snippet)
    else:
        print(f"Could not find exact snippet in {filename}")

    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(c)
    print(f'Processed {filename}')
