import 'package:flutter/material.dart';
import 'premium_placeholder_screen.dart';

class CustomerTermsConditionsScreen extends StatelessWidget {
  const CustomerTermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PremiumPlaceholderScreen(
      title: 'Terms & Conditions',
      icon: Icons.gavel_rounded,
      message: 'Read our platform terms and cooperative bylaws.',
    );
  }
}
