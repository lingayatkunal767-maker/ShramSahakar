import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'membership_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';
import '../../auth/views/welcome_view.dart';

class WorkerProfileScreen extends StatelessWidget {
  const WorkerProfileScreen({super.key});

  static const Color primaryPurple = Color(0xFF6B21A8);
  static const Color lightPurple = Color(0xFFF3E8FF);
  static const Color bgGray = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGray = Color(0xFF64748B);
  static const Color greenColor = Color(0xFF059669);
  static const Color lightGreen = Color(0xFFD1FAE5);
  static const Color redColor = Color(0xFFE11D48);

  WorkerStrings get s => languageProvider.strings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        return _buildContent(context);
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildHeader(),
                const SizedBox(height: 24),
                _buildProfileCard(),
                const SizedBox(height: 24),
                _buildSectionTitle(languageProvider.strings.cooperative),
                const SizedBox(height: 12),
                _buildCooperativeSection(context),
                const SizedBox(height: 24),
                _buildSectionTitle(languageProvider.strings.workerSupport),
                const SizedBox(height: 12),
                _buildSupportSection(),
                const SizedBox(height: 24),
                _buildSectionTitle(languageProvider.strings.appSettings),
                const SizedBox(height: 12),
                _buildSettingsSection(),
                const SizedBox(height: 24),
                _buildLogoutButton(context),
                const SizedBox(height: 16),
                _buildFooter(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: lightPurple,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              'S',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: primaryPurple,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.strings.myProfile,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: textDark,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              languageProvider.strings.servicesWorkerGuild,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: primaryPurple,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const Spacer(),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: const Icon(Icons.settings_outlined, color: textGray, size: 22),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 6,
            decoration: const BoxDecoration(
              color: primaryPurple,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/worker_avatar.jpg'), // Mock image
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -2,
                          right: -2,
                          child: GestureDetector(
                            onTap: () {
                              // Handle image upload
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: primaryPurple,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 12),
                            ),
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
                              Flexible(
                                child: Text(
                                  languageProvider.strings.rajeshKumar,
                                  style: GoogleFonts.inter(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: textDark,
                                    letterSpacing: -0.3,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: lightGreen,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  languageProvider.strings.activeMember,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: greenColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.verified, color: greenColor, size: 14),
                              const SizedBox(width: 4),
                              Text(languageProvider.customerStrings.verifiedWorker,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: greenColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(languageProvider.strings.membershipId, style: _labelStyle()),
                          const SizedBox(height: 8),
                          Text(languageProvider.strings.cooperativeSociety, style: _labelStyle()),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              languageProvider.strings.gw4409,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: textDark,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            languageProvider.strings.bandraTradesCoop,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: primaryPurple,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAEDFF).withValues(alpha: 0.5), // Very light purple
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFF3E8FF)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.security_rounded, color: primaryPurple, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          languageProvider.strings.verifiedMembershipLedger,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF4B5563),
                          ),
                        ),
                      ),
                    ],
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
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF64748B),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildCooperativeSection(BuildContext context) {
    return _buildCardGroup([
      _buildListItem(
        icon: Icons.verified_user_outlined,
        iconColor: greenColor,
        iconBg: lightGreen,
        title: languageProvider.strings.membership,
        trailing: _buildPill(languageProvider.strings.activeMemberStatus, lightGreen, greenColor),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MembershipScreen(),
            ),
          );
        },
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.domain_outlined,
        iconColor: primaryPurple,
        iconBg: lightPurple,
        title: languageProvider.strings.mySociety,
        trailing: Text(
          languageProvider.strings.bandraTradesCoop,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF4B5563),
          ),
        ),
      ),

      _buildDivider(),
      _buildListItem(
        icon: Icons.campaign_outlined,
        iconColor: const Color(0xFFD97706),
        iconBg: const Color(0xFFFEF3C7),
        title: languageProvider.strings.societyAnnouncements,
        subtitle: languageProvider.strings.agmNoticeDividend,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(color: primaryPurple, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
          ],
        ),
      ),
    ]);
  }

  Widget _buildSupportSection() {
    return _buildCardGroup([
      _buildListItem(
        icon: Icons.favorite_border_rounded,
        iconColor: primaryPurple,
        iconBg: const Color(0xFFFAEDFF), // Matches the very light purple
        title: languageProvider.strings.welfareInsurance,
        subtitle: languageProvider.strings.accidentCoverSociety,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: lightGreen.withValues(alpha: 0.3),
                border: Border.all(color: lightGreen, width: 1.5),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                languageProvider.strings.activePolicy,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: greenColor,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
          ],
        ),
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.warning_amber_rounded,
        iconColor: const Color(0xFFD97706),
        iconBg: const Color(0xFFFEF3C7).withValues(alpha: 0.5),
        title: languageProvider.strings.complaintsDisputes,
        trailing: const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.health_and_safety_outlined,
        iconColor: redColor,
        iconBg: const Color(0xFFFFE4E6),
        title: languageProvider.strings.workerSafety,
        subtitle: languageProvider.strings.emergencySupportProtocols,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE4E6),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                languageProvider.strings.sosActive,
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: redColor,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
          ],
        ),
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.menu_book_rounded,
        iconColor: const Color(0xFF0F766E),
        iconBg: const Color(0xFFD1FAE5).withValues(alpha: 0.5),
        title: languageProvider.strings.trainingCertifications,
        subtitle: languageProvider.strings.level2PlumbingBadge,
        trailing: const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
      ),
    ]);
  }

  Widget _buildSettingsSection() {
    return _buildCardGroup([
      _buildListItem(
        icon: Icons.translate_rounded,
        iconColor: const Color(0xFF4338CA),
        iconBg: const Color(0xFFE0E7FF),
        title: languageProvider.strings.language,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              languageProvider.strings.englishLang,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF4B5563),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
          ],
        ),
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.notifications_none_rounded,
        iconColor: primaryPurple,
        iconBg: lightPurple,
        title: languageProvider.strings.notifications,
        trailing: const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
      ),
      _buildDivider(),
      _buildListItem(
        icon: Icons.support_agent_rounded,
        iconColor: const Color(0xFF0369A1),
        iconBg: const Color(0xFFE0F2FE),
        title: languageProvider.strings.helpSupport,
        trailing: const Icon(Icons.chevron_right, color: Color(0xFFCBD5E1), size: 20),
      ),
    ]);
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const WelcomeView()),
          (route) => false,
        );
      },
      child: Container(
        width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECDD3)), // Light red border
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.logout_rounded, color: redColor, size: 20),
          const SizedBox(width: 8),
          Text(
            languageProvider.strings.logOut,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: redColor,
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildFooter() {
    return Center(
      child: Text(
        languageProvider.strings.workerAppVersion,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF94A3B8),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  TextStyle _labelStyle() {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: textGray,
    );
  }

  Widget _buildCardGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      color: Color(0xFFF1F5F9),
      indent: 66,
    );
  }

  Widget _buildPill(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}
