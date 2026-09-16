import os
import re

features = {
    'booking_tracking_screen.dart': 'booking_tracking',
    'customer_main_screen.dart': 'main',
    'chat_screen.dart': 'chat',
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
    with open(filepath, 'r', encoding='utf-8') as f:
        c = f.read()

    # Add VoiceGuideWrapper import
    if "import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';" not in c:
        c = c.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:sih_app/core/widgets/voice_guide_wrapper.dart';")

    # Add VoiceNavigationService import if missing
    if "import 'package:sih_app/core/services/voice_navigation_service.dart';" not in c:
        c = c.replace("import 'package:flutter/material.dart';", "import 'package:flutter/material.dart';\nimport 'package:sih_app/core/services/voice_navigation_service.dart';")

    # Wrap Scaffold (handle the first occurrence)
    if f"return VoiceGuideWrapper(featureKey: '{feature_key}', child: Scaffold(" not in c:
        c = c.replace("return Scaffold(", f"return VoiceGuideWrapper(featureKey: '{feature_key}', child: Scaffold(")
        # Since we opened VoiceGuideWrapper(, we must close it.
        # This is risky with regex. Instead of modifying all 10 files blindly, I will update them manually via multi_replace if needed. But let's try a safer approach: closing parenthesis replacement.
        # Actually, replacing the return Scaffold without closing it will cause syntax errors.
