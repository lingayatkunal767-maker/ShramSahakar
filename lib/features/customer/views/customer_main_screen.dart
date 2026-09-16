import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'customer_home_screen.dart';
import 'customer_my_bookings_screen.dart';
import 'customer_profile_screen.dart';
import 'customer_payments_screen.dart';

class CustomerMainScreen extends StatefulWidget {
  final int initialIndex;
  const CustomerMainScreen({super.key, this.initialIndex = 0});

  @override
  State<CustomerMainScreen> createState() => _CustomerMainScreenState();
}

class _CustomerMainScreenState extends State<CustomerMainScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      VoiceNavigationService.instance.speakFeature('main');
    });
  }


  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const CustomerHomeScreen(),
      const CustomerMyBookingsScreen(),
      const SizedBox(), // Placeholder for center FAB space
      const CustomerPaymentsScreen(), // Payments Screen
      const CustomerProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: _currentIndex == 1
          ? CustomerMyBookingsScreen(
              onBack: () => setState(() => _currentIndex = 0),
            )
          : _currentIndex == 3
              ? CustomerPaymentsScreen(
                  onBack: () => setState(() => _currentIndex = 0),
                )
              : _currentIndex == 4
                  ? CustomerProfileScreen(
                      onBack: () => setState(() => _currentIndex = 0),
                    )
                  : screens[_currentIndex],
      floatingActionButton: ListenableBuilder(
        listenable: VoiceNavigationService.instance,
        builder: (context, _) {
          final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
          return FloatingActionButton(
            onPressed: () {
              VoiceNavigationService.instance.toggleVoiceNavigation('main');
            },
            backgroundColor: isActive ? Colors.green : const Color(0xFF3812A6), // Premium purple
            elevation: 4,
            shape: const CircleBorder(),
            child: Icon(isActive ? Icons.record_voice_over : Icons.voice_over_off, color: Colors.white, size: 28),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shadowColor: Colors.black12,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      icon: Icons.home_rounded,
                      label: c.home,
                      index: 0,
                    ),
                    _buildNavItem(
                      icon: Icons.calendar_month_outlined,
                      label: c.bookings,
                      index: 1,
                    ),
                    // Empty space for the FAB
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const SizedBox(height: 28),
                        Text(languageProvider.customerStrings.voice,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    _buildNavItem(
                      icon: Icons.account_balance_wallet_outlined,
                      label: c.payments,
                      index: 3,
                    ),
                    _buildNavItem(
                      icon: Icons.person_outline_rounded,
                      label: c.profile,
                      index: 4,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;
    final color = isSelected ? const Color(0xFF3812A6) : const Color(0xFF9CA3AF);

    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
        
        if (VoiceNavigationService.instance.isVoiceNavigationActive) {
          String featureKey = 'home_tab';
          switch (index) {
            case 0: featureKey = 'home_tab'; break;
            case 1: featureKey = 'bookings_tab'; break;
            case 3: featureKey = 'payments_tab'; break;
            case 4: featureKey = 'profile_tab'; break;
          }
          // We don't handle index 2 here since it's the Voice Navigation FAB itself
          if (index != 2) {
            VoiceNavigationService.instance.speakFeature(featureKey, force: true);
          }
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
