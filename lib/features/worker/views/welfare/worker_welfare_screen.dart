import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_welfare_profile_screen.dart';
import 'worker_scheme_details_screen.dart';
import 'worker_application_status_screen.dart';
import '../../../../l10n/language_provider.dart';
import '../../../../l10n/worker_strings.dart';

class WorkerWelfareScreen extends StatefulWidget {
  final VoidCallback onBack;

  const WorkerWelfareScreen({super.key, required this.onBack});

  @override
  State<WorkerWelfareScreen> createState() => _WorkerWelfareScreenState();
}

class _WorkerWelfareScreenState extends State<WorkerWelfareScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _applicationFilterIndex = 0; // 0: All, 1: Pending, 2: Approved, 3: Rejected

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF9FAFB);
  static const Color textDark = Color(0xFF191C1E);
  static const Color textGray = Color(0xFF6B7280);
  static const Color cardShadow = Color(0x0A000000);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
      appBar: AppBar(
        backgroundColor: bgGray,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: widget.onBack,
        ),
        title: Text(
          languageProvider.strings.welfare,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textDark,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _buildCustomTabBar(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBenefitsTab(),
                  _buildSchemesTab(),
                  _buildApplicationsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: primaryPurple,
          borderRadius: BorderRadius.circular(20),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: textDark,
        labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        tabs: [
          Tab(text: languageProvider.strings.welfare),
          Tab(text: languageProvider.strings.availableSchemes),
          Tab(text: languageProvider.strings.myApplications),
        ],
      ),
    );
  }

  // ── BENEFITS TAB ─────────────────────────────────────────────────────────
  Widget _buildBenefitsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: languageProvider.strings.myBenefits,
            subtitle: languageProvider.strings.viewManageBenefits,
            icon: Icons.people_alt_rounded,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerWelfareProfileScreen()));
            },
          ),
          const SizedBox(height: 24),
          Text(
            languageProvider.strings.availableBenefits,
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: textDark),
          ),
          const SizedBox(height: 12),
          _buildBenefitItem(
            icon: Icons.health_and_safety_rounded,
            title: languageProvider.strings.accidentInsurance,
            subtitle: languageProvider.strings.medicalCoverage,
            status: languageProvider.strings.active,
            statusColor: const Color(0xFF059669),
            statusBg: const Color(0xFFD1FAE5),
          ),
          const SizedBox(height: 12),
          _buildBenefitItem(
            icon: Icons.shield_rounded,
            title: languageProvider.strings.accidentInsurance,
            subtitle: languageProvider.strings.accidentFinancialSupport,
            status: languageProvider.strings.active,
            statusColor: const Color(0xFF059669),
            statusBg: const Color(0xFFD1FAE5),
          ),
          const SizedBox(height: 12),
          _buildBenefitItem(
            icon: Icons.savings_rounded,
            title: languageProvider.strings.pensionSchemeName,
            subtitle: languageProvider.strings.longTermSecurity,
            status: languageProvider.strings.active,
            statusColor: const Color(0xFF059669),
            statusBg: const Color(0xFFD1FAE5),
          ),
          const SizedBox(height: 12),
          _buildBenefitItem(
            icon: Icons.school_rounded,
            title: languageProvider.strings.educationSupport,
            subtitle: s.educationSupportDesc,
            status: languageProvider.strings.active,
            statusColor: const Color(0xFF059669),
            statusBg: const Color(0xFFD1FAE5),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildBenefitItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String status,
    required Color statusColor,
    required Color statusBg,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryPurple, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: textDark),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, color: textGray, height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded, color: textGray, size: 20),
        ],
      ),
    );
  }

  // ── SCHEMES TAB ──────────────────────────────────────────────────────────
  Widget _buildSchemesTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: languageProvider.strings.welfareSchemes,
            subtitle: languageProvider.strings.schemesDescription,
            icon: Icons.article_rounded,
          ),
          const SizedBox(height: 24),
          Text(
            languageProvider.strings.availableSchemes,
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: textDark),
          ),
          const SizedBox(height: 12),
          _buildSchemeItem(
            icon: Icons.account_balance_rounded,
            iconColor: const Color(0xFF059669),
            title: languageProvider.strings.pensionSchemeName,
            subtitle: languageProvider.strings.pensionSchemeDesc,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerSchemeDetailsScreen()));
            },
          ),
          const SizedBox(height: 12),
          _buildSchemeItem(
            icon: Icons.health_and_safety_rounded,
            iconColor: const Color(0xFF059669),
            title: languageProvider.strings.ayushmanName,
            subtitle: s.healthInsuranceUpTo5Lakh,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerSchemeDetailsScreen()));
            },
          ),
          const SizedBox(height: 12),
          _buildSchemeItem(
            icon: Icons.build_rounded,
            iconColor: const Color(0xFF2563EB),
            title: languageProvider.strings.skillSchemeName,
            subtitle: languageProvider.strings.skillSchemeDesc,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerSchemeDetailsScreen()));
            },
          ),
          const SizedBox(height: 12),
          _buildSchemeItem(
            icon: Icons.home_rounded,
            iconColor: const Color(0xFF2563EB),
            title: languageProvider.strings.housingSchemeName,
            subtitle: languageProvider.strings.housingSchemeDesc,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerSchemeDetailsScreen()));
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSchemeItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textDark),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, color: textGray),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: textGray, size: 20),
          ],
        ),
      ),
    );
  }

  // ── APPLICATIONS TAB ─────────────────────────────────────────────────────
  Widget _buildApplicationsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderCard(
            title: languageProvider.strings.myApplications,
            subtitle: languageProvider.strings.trackApplications,
            icon: Icons.library_books_rounded,
          ),
          const SizedBox(height: 20),
          _buildFilterRow(),
          const SizedBox(height: 20),
          _buildApplicationItem(
            icon: Icons.health_and_safety_rounded,
            iconColor: const Color(0xFF059669),
            title: languageProvider.strings.ayushmanName,
            applicationId: s.applicationWB123456,
            appliedOn: s.aug12_2025,
            status: languageProvider.strings.approved,
            statusColor: const Color(0xFF059669),
            statusBg: const Color(0xFFD1FAE5),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerApplicationStatusScreen()));
            },
          ),
          const SizedBox(height: 12),
          _buildApplicationItem(
            icon: Icons.account_balance_rounded,
            iconColor: const Color(0xFF059669),
            title: languageProvider.strings.pensionSchemeName,
            applicationId: s.applicationWB789012,
            appliedOn: s.aug5_2025,
            status: languageProvider.strings.underReview,
            statusColor: const Color(0xFFD97706),
            statusBg: const Color(0xFFFEF3C7),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerApplicationStatusScreen()));
            },
          ),
          const SizedBox(height: 12),
          _buildApplicationItem(
            icon: Icons.build_rounded,
            iconColor: primaryPurple,
            title: languageProvider.strings.skillSchemeName,
            applicationId: s.applicationWB345678,
            appliedOn: s.jul28_2025,
            status: languageProvider.strings.rejected,
            statusColor: const Color(0xFFDC2626),
            statusBg: const Color(0xFFFEE2E2),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerApplicationStatusScreen()));
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildFilterPill(s.allFilter, 0),
          const SizedBox(width: 8),
          _buildFilterPill(languageProvider.strings.pending, 1),
          const SizedBox(width: 8),
          _buildFilterPill(languageProvider.strings.approved, 2),
          const SizedBox(width: 8),
          _buildFilterPill(languageProvider.strings.rejected, 3),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String label, int index) {
    final isSelected = _applicationFilterIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _applicationFilterIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryPurple : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? primaryPurple : const Color(0xFFE5E7EB)),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : textDark,
          ),
        ),
      ),
    );
  }

  Widget _buildApplicationItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String applicationId,
    required String appliedOn,
    required String status,
    required Color statusColor,
    required Color statusBg,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textDark),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.applicationIdLabel(applicationId),
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: textGray),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.appliedOnLabel(appliedOn),
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, color: textGray),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: statusColor),
                  ),
                ),
                const SizedBox(height: 24),
                const Icon(Icons.chevron_right_rounded, color: textGray, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── REUSABLE HEADER CARD ─────────────────────────────────────────────────
  Widget _buildHeaderCard({required String title, required String subtitle, required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primaryPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: textDark),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, color: textGray, height: 1.3),
                  ),
                ],
              ),
            ),
            if (onTap != null) const Icon(Icons.chevron_right_rounded, color: textGray, size: 24),
          ],
        ),
      ),
    );
  }
}
