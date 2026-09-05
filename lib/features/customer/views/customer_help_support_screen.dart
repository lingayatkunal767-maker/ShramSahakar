import 'package:flutter/material.dart';
import 'premium_placeholder_screen.dart';

class CustomerHelpSupportScreen extends StatelessWidget {
  const CustomerHelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PremiumPlaceholderScreen(
      title: 'Help & Support',
      icon: Icons.support_agent_rounded,
      message: 'Find FAQs or contact our 24x7 helpline for assistance.',
    );
  }
}
