import 'package:flutter/material.dart';
import 'premium_placeholder_screen.dart';

class CustomerSavedAddressesScreen extends StatelessWidget {
  const CustomerSavedAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PremiumPlaceholderScreen(
      title: 'Saved Addresses',
      icon: Icons.location_on_rounded,
      message: 'Manage your home, work, and other addresses here.',
    );
  }
}
