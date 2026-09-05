import 'package:flutter/material.dart';
import 'premium_placeholder_screen.dart';

class CustomerPrivacySecurityScreen extends StatelessWidget {
  const CustomerPrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PremiumPlaceholderScreen(
      title: 'Privacy & Security',
      icon: Icons.security_rounded,
      message: 'Manage your account security and biometric lock settings.',
    );
  }
}
