import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import 'customer_personal_info_screen.dart';
import 'customer_saved_addresses_screen.dart';
import 'customer_my_bookings_screen.dart';
import 'customer_payments_screen.dart';
import 'customer_help_support_screen.dart';
import 'customer_privacy_security_screen.dart';
import 'customer_terms_conditions_screen.dart';
import 'customer_about_services_screen.dart';
import '../../auth/views/language_screen.dart';
import '../../auth/views/welcome_view.dart';

class CustomerProfileScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const CustomerProfileScreen({super.key, this.onBack});

  @override
  State<CustomerProfileScreen> createState() => _CustomerProfileScreenState();
}

class _CustomerProfileScreenState extends State<CustomerProfileScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF9F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBF9F8),
        elevation: 0,
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
                onPressed: widget.onBack,
              )
            : null,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF3812A6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.share_outlined, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Text(languageProvider.customerStrings.profile,
              style: GoogleFonts.inter(
                color: const Color(0xFF3812A6),
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF374151)),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF3812A6),
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(context),
              const SizedBox(height: 24),
              _buildSectionTitle(c.accountAndDetails),
              _buildMenuItem(
                icon: Icons.person_outline_rounded,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFEDE9FE),
                title: c.personalInformation,
                subtitle: c.nameMobileNumberEmail,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerPersonalInfoScreen())),
              ),
              _buildMenuItem(
                icon: Icons.home_work_outlined,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFDBEAFE),
                title: c.savedAddresses,
                subtitle: c.homeWorkOtherAddresses,
                badgeText: c.num2Saved,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerSavedAddressesScreen())),
              ),
              _buildMenuItem(
                icon: Icons.calendar_month_outlined,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                title: c.myBookings,
                subtitle: c.viewUpcomingOngoingBooking,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerMyBookingsScreen())),
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(c.financialsPreferences),
              _buildMenuItem(
                icon: Icons.account_balance_wallet_outlined,
                iconColor: const Color(0xFF6366F1),
                iconBg: const Color(0xFFE0E7FF),
                title: c.paymentsTransactions,
                subtitle: c.paymentMethodsVisitingCharges,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerPaymentsScreen())),
              ),
              _buildMenuItem(
                icon: Icons.notifications_none_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFDBEAFE),
                title: c.notifications,
                subtitle: c.bookingPaymentAndAlerts,
                isToggle: true,
                toggleValue: _notificationsEnabled,
                onToggle: (value) => setState(() => _notificationsEnabled = value),
              ),
              _buildMenuItem(
                icon: Icons.translate_rounded,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                title: c.language,
                subtitle: c.languageSubtitle,
                badgeText: c.english,
                badgeBgColor: const Color(0xFFEDE9FE),
                badgeTextColor: const Color(0xFF8B5CF6),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageScreen())),
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(c.supportGovernance),
              _buildMenuItem(
                icon: Icons.support_agent_rounded,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFEDE9FE),
                title: c.helpSupport,
                subtitle: c.faqs24x7HelplineReport,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerHelpSupportScreen())),
              ),
              _buildMenuItem(
                icon: Icons.security_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFDBEAFE),
                title: c.privacySecurity,
                subtitle: c.accountSecurityBiometricLock,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerPrivacySecurityScreen())),
              ),
              _buildMenuItem(
                icon: Icons.gavel_rounded,
                iconColor: const Color(0xFF6B7280),
                iconBg: const Color(0xFFF3F4F6),
                title: c.termsConditions,
                subtitle: c.platformTermsCooperativeBylaws,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerTermsConditionsScreen())),
              ),
              _buildMenuItem(
                icon: Icons.info_outline_rounded,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFEDE9FE),
                title: c.aboutServices,
                subtitle: c.cooperativeGigServicesPlatform,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerAboutServicesScreen())),
              ),
              const SizedBox(height: 32),
              
              // Logout Button
              GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomeView()),
                    (route) => false,
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded, color: Color(0xFFDC2626), size: 20),
                      const SizedBox(width: 8),
                      Text(languageProvider.customerStrings.logOut,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFDC2626),
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Delete Account
              Center(
                child: GestureDetector(
                  onTap: () {
                    // Action for delete account
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.delete_outline_rounded, color: Color(0xFF6B7280), size: 16),
                      const SizedBox(width: 6),
                      Text(languageProvider.customerStrings.deleteCitizenAccount,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF6B7280),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Footer
              Center(
                child: Column(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified_user_outlined, color: Color(0xFF16A34A), size: 16),
                        const SizedBox(width: 6),
                        Text(languageProvider.customerStrings.secureInclusiveCooperative,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF374151),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(languageProvider.customerStrings.thankYouForUsingPlatform,
                      style: GoogleFonts.inter(
                        color: const Color(0xFF6B7280),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: NetworkImage('https://i.pravatar.cc/150?img=11'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Rajesh Patil',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF111827),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerPersonalInfoScreen())),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E8FF),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.edit_rounded, color: Color(0xFF3812A6), size: 12),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(languageProvider.customerStrings.edit,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF3812A6),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.phone_iphone_rounded, color: Color(0xFF3812A6), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '+91 98XXXXXX45',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: const Color(0xFF4B5563),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: Color(0xFF16A34A), size: 14),
                          const SizedBox(width: 4),
                          Text(languageProvider.customerStrings.ahmednagarMaharashtra,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: const Color(0xFF4B5563),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1FAE5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.badge_outlined, color: Color(0xFF059669), size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.customerStrings.verifiedCitizenMember,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        'Smart ID #MH-26-8842',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF86EFAC),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(languageProvider.customerStrings.tier1,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF14532D),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF6B7280),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String subtitle,
    String? badgeText,
    Color? badgeBgColor,
    Color? badgeTextColor,
    bool isToggle = false,
    bool toggleValue = false,
    Function(bool)? onToggle,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: isToggle ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF3F4F6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.01),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      if (badgeText != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: badgeBgColor ?? const Color(0xFFE5E7EB),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            badgeText,
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: badgeTextColor ?? const Color(0xFF4B5563),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            if (isToggle)
              CupertinoSwitch(
                value: toggleValue,
                onChanged: onToggle,
                activeTrackColor: const Color(0xFF3812A6),
              )
            else
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF9CA3AF), size: 20),
          ],
        ),
      ),
    );
  }
}
