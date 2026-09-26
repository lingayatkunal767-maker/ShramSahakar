import 'package:flutter/material.dart';
import '../services/voice_navigation_service.dart';

class VoiceGuide extends StatefulWidget {
  final String featureKey;

  const VoiceGuide({
    Key? key,
    required this.featureKey,
  }) : super(key: key);

  @override
  State<VoiceGuide> createState() => _VoiceGuideState();
}

class _VoiceGuideState extends State<VoiceGuide> {
  @override
  void initState() {
    super.initState();
    // Schedule it to run after the current frame to avoid blocking UI build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      VoiceNavigationService.instance.speakFeature(widget.featureKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    // This widget doesn't render anything visually.
    return const SizedBox.shrink();
  }
}
