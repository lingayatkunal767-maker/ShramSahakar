import 'package:flutter/material.dart';
import 'premium_placeholder_screen.dart';

class CustomerAboutServicesScreen extends StatelessWidget {
  const CustomerAboutServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PremiumPlaceholderScreen(
      title: 'About Services',
      icon: Icons.info_outline_rounded,
      message: 'Learn more about the Cooperative Gig Services Platform.',
    );
  }
}
