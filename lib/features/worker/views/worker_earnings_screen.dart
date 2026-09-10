import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'worker_transaction_details_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerEarningsScreen extends StatefulWidget {
  const WorkerEarningsScreen({super.key});

  @override
  State<WorkerEarningsScreen> createState() => _WorkerEarningsScreenState();
}

class _WorkerEarningsScreenState extends State<WorkerEarningsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color tealBg = Color(0xFF86F2E4);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenColor = Color(0xFF059669);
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
          icon: const Icon(Icons.arrow_back, color: Color(0xFF191C1E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          languageProvider.strings.navEarnings,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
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
                  _buildTodayTab(),
                  _buildThisWeekTab(),
                  _buildThisMonthTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── APP BAR ──────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: primaryPurple,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(Icons.handshake_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      languageProvider.strings.services,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF191C1E),
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1DBFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'PRO',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF2D0050),
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  languageProvider.strings.societyMember,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF6B7280),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
                boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.notifications_none_rounded, color: Color(0xFF191C1E), size: 22),
                  Positioned(
                    top: 9,
                    right: 9,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBA1A1A),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE6E8EA),
                borderRadius: BorderRadius.circular(13),
                boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/images/worker_avatar.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.person, color: Colors.grey),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── HEADER ─────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              languageProvider.strings.navEarnings,
              style: GoogleFonts.inter(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF191C1E),
                letterSpacing: -0.5,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFDF6),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified_rounded, color: Color(0xFF006A61), size: 14),
                  const SizedBox(width: 4),
                  Text(
                    'Co-op Retained 100%',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF006A61),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Track your income and payments',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF6B7280),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // ── CUSTOM TAB BAR ─────────────────────────────────────────────────────
  Widget _buildCustomTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: primaryPurple,
          borderRadius: BorderRadius.circular(8),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.black87,
        labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        tabs: [
          Tab(text: languageProvider.strings.today),
          Tab(text: languageProvider.strings.thisWeek),
          Tab(text: languageProvider.strings.thisMonth),
        ],
      ),
    );
  }

  // ── TODAY TAB ─────────────────────────────────────────────────────────────
  Widget _buildTodayTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTodayEarningsCard(),
          const SizedBox(height: 16),
          _buildNextPayoutCard(),
          const SizedBox(height: 24),
          _buildSectionHeader(languageProvider.strings.earningsBreakdown, onViewAll: () {}),
          const SizedBox(height: 12),
          _buildEarningsBreakdown(),
          const SizedBox(height: 24),
          _buildSectionHeader('Recent Jobs', onViewAll: () {}),
          const SizedBox(height: 12),
          _buildRecentJobs(),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  // ── TODAY EARNINGS CARD ──────────────────────────────────────────────────
  Widget _buildTodayEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1DBFF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.account_balance_wallet_rounded, color: primaryPurple, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "Today's Earnings",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191C1E),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFDF6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF006A61),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Live',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF006A61),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '₹1,650',
                    style: GoogleFonts.inter(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF191C1E),
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_upward_rounded, color: Color(0xFF059669), size: 14),
                    const SizedBox(width: 2),
                    Text(
                      '12% vs. yesterday',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF059669),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Color(0xFFF2F4F6), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem(languageProvider.strings.completedJobs, '2'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem('Active Hours', '4h 20m'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem(languageProvider.strings.avgPerJob, '₹825'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
          ),
        ),
      ],
    );
  }

  // ── NEXT PAYOUT CARD ─────────────────────────────────────────────────────
  Widget _buildNextPayoutCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F5FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1DBFF), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 2))],
            ),
            child: const Icon(Icons.event_available_rounded, color: primaryPurple, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Next Payout',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '21 May 2025',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Earnings will be transferred to your bank account.',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFF6B7280)),
        ],
      ),
    );
  }

  // ── SECTION HEADER ───────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, {required VoidCallback onViewAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
          ),
        ),
        GestureDetector(
          onTap: onViewAll,
          child: Text(
            'View All',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: primaryPurple,
            ),
          ),
        ),
      ],
    );
  }

  // ── EARNINGS BREAKDOWN ───────────────────────────────────────────────────
  Widget _buildEarningsBreakdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        children: [
          _buildBreakdownRow(
            icon: Icons.person_outline_rounded,
            title: languageProvider.strings.labourEarnings,
            subtitle: '2 verified visits @ ₹600 each',
            amount: '₹1,200',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.access_time_rounded,
            title: languageProvider.strings.visitingInspectionCharges,
            subtitle: '2 visits @ ₹150 each',
            amount: '₹300',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.build_outlined,
            title: 'Other Worker Earnings',
            subtitle: 'Tool charges / extra work',
            amount: '₹150',
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: const BoxDecoration(
              color: Color(0xFFF4F6F9),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.monetization_on_outlined, color: primaryPurple, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total earnings after co-op deduction',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF191C1E),
                        ),
                      ),
                      Text(
                        '100% retained by the co-op',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '₹1,650',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF1DBFF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryPurple, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF191C1E),
            ),
          ),
        ],
      ),
    );
  }

  // ── RECENT JOBS ─────────────────────────────────────────────────────────
  Widget _buildRecentJobs() {
    return Column(
      children: [
        _buildJobCard(
          icon: Icons.plumbing_rounded,
          title: languageProvider.strings.plumbingService,
          date: '20 May 2025 · 10:30 AM',
          location: 'Greenwood Heights, Flat 402',
          amount: '₹750',
          status: languageProvider.strings.completed,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkerTransactionDetailsScreen()),
            );
          },
        ),
        const SizedBox(height: 12),
        _buildJobCard(
          icon: Icons.plumbing_rounded,
          title: 'Plumbing Repair',
          date: '18 May 2025 · 02:15 PM',
          location: 'Sector 12, Mumbai',
          amount: '₹900',
          status: languageProvider.strings.completed,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkerTransactionDetailsScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildJobCard({
    required IconData icon,
    required String title,
    required String date,
    required String location,
    required String amount,
    required String status,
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
              color: const Color(0xFFF1DBFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryPurple, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Text(
                      amount,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFDF6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF006A61),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      date,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  location,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  // ── THIS WEEK TAB ────────────────────────────────────────────────────────
  Widget _buildThisWeekTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildThisWeekEarningsCard(),
          const SizedBox(height: 24),
          _buildSectionHeader(languageProvider.strings.earningsBreakdown, onViewAll: () {}),
          const SizedBox(height: 12),
          _buildThisWeekEarningsBreakdown(),
          const SizedBox(height: 16),
          _buildWeeklySummary(),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  // ── THIS WEEK EARNINGS CARD ──────────────────────────────────────────────
  Widget _buildThisWeekEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.account_balance_wallet_rounded, color: primaryPurple, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "This Week's Earnings",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191C1E),
                    ),
                  ),
                  Text(
                    "19 May – 25 May 2025",
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '₹8,450',
                    style: GoogleFonts.inter(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF191C1E),
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_upward_rounded, color: Color(0xFF059669), size: 14),
                    const SizedBox(width: 2),
                    Text(
                      '18% vs. last week',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF059669),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem(languageProvider.strings.completedJobs, '6'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem('Active Hours', '14h 20m'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem(languageProvider.strings.avgPerJob, '₹1,408'),
            ],
          ),
          const SizedBox(height: 24),
          _buildWeeklyChart(),
        ],
      ),
    );
  }

  // ── WEEKLY CHART ─────────────────────────────────────────────────────────
  Widget _buildWeeklyChart() {
    return SizedBox(
      height: 140,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1000,
            getDrawingHorizontalLine: (value) {
              return const FlLine(
                color: Color(0xFFF2F4F6),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final titles = [
                    'Mon\n19', 'Tue\n20', 'Wed\n21', 'Thu\n22', 'Fri\n23', 'Sat\n24', 'Sun\n25'
                  ];
                  if (value.toInt() >= 0 && value.toInt() < titles.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text(
                        titles[value.toInt()],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF9CA3AF),
                          fontWeight: FontWeight.w500,
                          fontSize: 9,
                          height: 1.2,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1000,
                reservedSize: 24,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return _buildYAxisLabel('0');
                  if (value == 1000) return _buildYAxisLabel('1k');
                  if (value == 2000) return _buildYAxisLabel('2k');
                  if (value == 3000) return _buildYAxisLabel('3k');
                  if (value == 4000) return _buildYAxisLabel('4k');
                  return const Text('');
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 4500,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 400),
                FlSpot(1, 1200),
                FlSpot(2, 600),
                FlSpot(3, 2450),
                FlSpot(4, 900),
                FlSpot(5, 1400),
                FlSpot(6, 1500),
              ],
              isCurved: false,
              color: primaryPurple,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 3,
                    color: Colors.white,
                    strokeWidth: 2,
                    strokeColor: primaryPurple,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    primaryPurple.withValues(alpha: 0.2),
                    primaryPurple.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => Colors.white,
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((LineBarSpot touchedSpot) {
                  return LineTooltipItem(
                    '₹${touchedSpot.y.toInt()}',
                    GoogleFonts.inter(
                      color: const Color(0xFF191C1E),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                    children: [
                      TextSpan(
                        text: '\nThu, 22 May',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF6B7280),
                          fontWeight: FontWeight.w500,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildYAxisLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 6.0),
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: GoogleFonts.inter(
          color: const Color(0xFF9CA3AF),
          fontWeight: FontWeight.w500,
          fontSize: 10,
        ),
      ),
    );
  }

  // ── THIS WEEK EARNINGS BREAKDOWN ─────────────────────────────────────────
  Widget _buildThisWeekEarningsBreakdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        children: [
          _buildBreakdownRow(
            icon: Icons.person_outline_rounded,
            title: languageProvider.strings.labourEarnings,
            subtitle: '5 verified visits @ ₹1,120 each',
            amount: '₹5,600',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.access_time_rounded,
            title: languageProvider.strings.visitingInspectionCharges,
            subtitle: '6 visits @ ₹200 each',
            amount: '₹1,200',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.build_outlined,
            title: 'Other Worker Earnings',
            subtitle: 'Tool charges / extra work',
            amount: '₹650',
          ),
        ],
      ),
    );
  }

  // ── WEEKLY SUMMARY ───────────────────────────────────────────────────────
  Widget _buildWeeklySummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFDF6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.trending_up_rounded, color: Color(0xFF006A61), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weekly Summary',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006A61),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Your earnings are 18% higher\nthan last week. Keep it up!',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF006A61).withValues(alpha: 0.8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.bar_chart_rounded, color: Color(0xFF006A61), size: 20),
          ),
        ],
      ),
    );
  }

  // ── THIS MONTH TAB ───────────────────────────────────────────────────────
  Widget _buildThisMonthTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMonthSelector(),
          const SizedBox(height: 16),
          _buildThisMonthEarningsCard(),
          const SizedBox(height: 24),
          _buildSectionHeader('Monthly Breakdown', onViewAll: () {}),
          const SizedBox(height: 12),
          _buildThisMonthEarningsBreakdown(),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  // ── MONTH SELECTOR ───────────────────────────────────────────────────────
  Widget _buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left_rounded, color: Color(0xFF191C1E)),
          onPressed: () {},
        ),
        Text(
          'May 2025',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right_rounded, color: Color(0xFF191C1E)),
          onPressed: () {},
        ),
      ],
    );
  }

  // ── THIS MONTH EARNINGS CARD ─────────────────────────────────────────────
  Widget _buildThisMonthEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.stars_rounded, color: primaryPurple, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "This Month's Earnings",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191C1E),
                    ),
                  ),
                  Text(
                    "19 May – 31 May 2025",
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '₹18,450',
                    style: GoogleFonts.inter(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF191C1E),
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_upward_rounded, color: Color(0xFF059669), size: 14),
                    const SizedBox(width: 2),
                    Text(
                      '22% vs. last month',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF059669),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem(languageProvider.strings.completedJobs, '22'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem('Active Hours', '68h 30m'),
              Container(width: 1, height: 30, color: const Color(0xFFF2F4F6)),
              _buildStatItem(languageProvider.strings.avgPerJob, '₹839'),
            ],
          ),
          const SizedBox(height: 24),
          _buildMonthlyChart(),
        ],
      ),
    );
  }

  // ── MONTHLY CHART ────────────────────────────────────────────────────────
  Widget _buildMonthlyChart() {
    return SizedBox(
      height: 160,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 6000,
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Colors.white,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  '₹${rod.toY.toInt()}',
                  GoogleFonts.inter(
                    color: const Color(0xFF191C1E),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                getTitlesWidget: (double value, TitleMeta meta) {
                  final titles = ['1-7\nMay', '8-14\nMay', '15-21\nMay', '22-31\nMay'];
                  if (value.toInt() >= 0 && value.toInt() < titles.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        titles[value.toInt()],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF9CA3AF),
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          height: 1.2,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                interval: 2000,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return _buildYAxisLabel('0');
                  if (value == 2000) return _buildYAxisLabel('2k');
                  if (value == 4000) return _buildYAxisLabel('4k');
                  if (value == 6000) return _buildYAxisLabel('6k');
                  return const Text('');
                },
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 2000,
            getDrawingHorizontalLine: (value) {
              return const FlLine(
                color: Color(0xFFF2F4F6),
                strokeWidth: 1,
              );
            },
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: 1800,
                  color: primaryPurple,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [
                BarChartRodData(
                  toY: 3200,
                  color: primaryPurple,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
            BarChartGroupData(
              x: 2,
              barRods: [
                BarChartRodData(
                  toY: 3800,
                  color: primaryPurple,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
            BarChartGroupData(
              x: 3,
              barRods: [
                BarChartRodData(
                  toY: 5400,
                  color: primaryPurple,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── THIS MONTH EARNINGS BREAKDOWN ────────────────────────────────────────
  Widget _buildThisMonthEarningsBreakdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        children: [
          _buildBreakdownRow(
            icon: Icons.person_outline_rounded,
            title: languageProvider.strings.labourEarnings,
            subtitle: '22 verified visits @ ₹680 each',
            amount: '₹14,950',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.access_time_rounded,
            title: languageProvider.strings.visitingInspectionCharges,
            subtitle: '2 visits @ ₹150 each',
            amount: '₹2,400',
          ),
          const Divider(color: Color(0xFFF2F4F6), height: 1, indent: 56),
          _buildBreakdownRow(
            icon: Icons.build_outlined,
            title: 'Other Worker Earnings',
            subtitle: 'Tool charges / extra work',
            amount: '₹1,100',
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: const BoxDecoration(
              color: Color(0xFFDCFDF6),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline_rounded, color: Color(0xFF006A61), size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total earnings after co-op deduction',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF006A61),
                        ),
                      ),
                      Text(
                        '100% retained by the co-op',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF006A61),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '₹18,450',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF006A61),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
