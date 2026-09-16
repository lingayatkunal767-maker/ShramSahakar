import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import 'worker_emergency_screen.dart';

import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';
import '../../worker/views/worker_service_request_screen.dart';
import '../../worker/views/worker_enroute_screen.dart';
import '../../worker/views/worker_emergency_request_screen.dart';
import '../../worker/views/worker_earnings_screen.dart';
import '../../worker/views/worker_jobs_screen.dart';
import '../../profile/views/worker_profile_screen.dart';
import '../../worker/views/welfare/worker_welfare_screen.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  bool _isAvailable = true;
  bool _emergencyMode = false;
  bool _earningsVisible = false;
  int _currentIndex = 0;
  Offset _fabPosition = const Offset(300, 600);

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color tealBg = Color(0xFF86F2E4);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenColor = Color(0xFF059669);
  static const Color cardShadow = Color(0x0A000000);

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder watches the global languageProvider singleton
    // and rebuilds this screen whenever the language changes.
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = languageProvider.strings;
        return _buildScaffold(context, s);
      },
    );
  }

  Widget _buildScaffold(BuildContext context, WorkerStrings s) {
    final List<Widget> screens = [
      SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 14),
                _buildAppBar(s),
                const SizedBox(height: 18),
                _buildGreeting(s),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(flex: 3, child: _buildAvailabilityCard(s)),
                    const SizedBox(width: 10),
                    Expanded(flex: 2, child: _buildEmergencyJobsCard(s)),
                  ],
                ),
                const SizedBox(height: 20),
                _buildTodaysSummary(s),
                const SizedBox(height: 20),
                _buildCurrentJobSection(s),
                const SizedBox(height: 20),
                _buildUpcomingBookingBanner(s),
                const SizedBox(height: 20),
                _buildNewServiceRequestSection(s),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
      WorkerJobsScreen(onBack: () => setState(() => _currentIndex = 0)),
      WorkerEarningsScreen(onBack: () => setState(() => _currentIndex = 0)),
      WorkerWelfareScreen(onBack: () => setState(() => _currentIndex = 0)),
      const WorkerProfileScreen(),
    ];

    return Stack(
      children: [
        Scaffold(
          backgroundColor: bgGray,
          body: IndexedStack(
            index: _currentIndex,
            children: screens,
          ),
          bottomNavigationBar: _buildBottomNav(s),
        ),
        Positioned(
          left: _fabPosition.dx,
          top: _fabPosition.dy,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _fabPosition = Offset(
                  _fabPosition.dx + details.delta.dx,
                  _fabPosition.dy + details.delta.dy,
                );
              });
            },
            child: ListenableBuilder(
              listenable: VoiceNavigationService.instance,
              builder: (context, _) {
                final isActive =
                    VoiceNavigationService.instance.isVoiceNavigationActive;
                return FloatingActionButton(
                  onPressed: () {
                    VoiceNavigationService.instance
                        .toggleVoiceNavigation('worker_home');
                  },
                  backgroundColor: isActive
                      ? Colors.green
                      : const Color(0xFF3812A6), // Premium purple
                  elevation: 4,
                  shape: const CircleBorder(),
                  child: Icon(
                      isActive ? Icons.record_voice_over : Icons.voice_over_off,
                      color: Colors.white,
                      size: 28),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // ── APP BAR ──────────────────────────────────────────────────────────────
  Widget _buildAppBar(s) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              'assets/images/shramsahakar_logo_new.png',
              height: 42,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.handyman, color: Colors.grey),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      s.services,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF191C1E),
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1DBFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s.pro,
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
                  s.societyMember,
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
                boxShadow: const [
                  BoxShadow(
                      color: cardShadow, blurRadius: 8, offset: Offset(0, 2))
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.notifications_none_rounded,
                      color: Color(0xFF191C1E), size: 22),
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
            GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const WorkerEmergencyScreen()));
              },
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF0000), // Vibrant Emergency Red
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0xFFFF0000).withValues(alpha: 0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 4))
                  ],
                ),
                child: Center(
                  child: Text(
                    languageProvider.strings.sos,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── GREETING ─────────────────────────────────────────────────────────────
  Widget _buildGreeting(s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.rameshNameWave,
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: tealBg,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_rounded,
                  color: Color(0xFF006F66), size: 14),
              const SizedBox(width: 5),
              Text(
                s.verifiedWorkerMember,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF006F66),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── AVAILABILITY CARD ─────────────────────────────────────────────────────
  Widget _buildAvailabilityCard(s) {
    return GestureDetector(
      onTap: () =>
          VoiceNavigationService.instance.speakFeature('worker_availability'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  s.availability,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: _isAvailable,
                    onChanged: (val) => setState(() => _isAvailable = val),
                    activeThumbColor: Colors.white,
                    activeTrackColor: const Color(0xFF006A61),
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: const Color(0xFFD1D5DB),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _isAvailable ? greenColor : const Color(0xFF9CA3AF),
                    shape: BoxShape.circle,
                    boxShadow: _isAvailable
                        ? [
                            BoxShadow(
                                color: greenColor.withValues(alpha: 0.4),
                                blurRadius: 4,
                                spreadRadius: 1)
                          ]
                        : null,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _isAvailable ? s.online : s.offline,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color:
                          _isAvailable ? greenColor : const Color(0xFF9CA3AF),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── EMERGENCY JOBS CARD ───────────────────────────────────────────────────
  Widget _buildEmergencyJobsCard(s) {
    return GestureDetector(
      onTap: () {
        VoiceNavigationService.instance.speakFeature('worker_emergency_jobs');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const WorkerEmergencyRequestScreen(),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFDC2626),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFEF4444).withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.campaign_rounded,
              color: Colors.white,
              size: 22,
            ),
            const SizedBox(height: 10),
            Text(
              s.emergency,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              s.active,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFFE4E1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── TODAY'S SUMMARY ───────────────────────────────────────────────────────
  Widget _buildTodaysSummary(s) {
    return GestureDetector(
      onTap: () =>
          VoiceNavigationService.instance.speakFeature('worker_todays_summary'),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                s.todaysSummary,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF191C1E),
                  letterSpacing: -0.1,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${s.shift}: ${s.shiftTime0918}',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                    child: _buildSummaryCard(
                  label: s.jobs,
                  icon: Icons.assignment_outlined,
                  iconColor: primaryPurple,
                  valueWidget: Text(
                    '2',
                    style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF191C1E),
                        letterSpacing: -1),
                  ),
                  subLabel: s.assigned,
                  accent: const Color(0xFFF1DBFF),
                )),
                const SizedBox(width: 10),
                Expanded(
                    child: _buildSummaryCard(
                  label: s.done,
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: const Color(0xFF006A61),
                  valueWidget: Text(
                    '1',
                    style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF006A61),
                        letterSpacing: -1),
                  ),
                  subLabel: s.completed,
                  accent: const Color(0xFFDCFDF6),
                )),
                const SizedBox(width: 10),
                Expanded(child: _buildEarningsCard(s)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String label,
    required IconData icon,
    required Color iconColor,
    required Widget valueWidget,
    required String subLabel,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6B7280),
                    letterSpacing: 0.5),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                    color: accent, borderRadius: BorderRadius.circular(6)),
                child: Icon(icon, color: iconColor, size: 13),
              ),
            ],
          ),
          const SizedBox(height: 6),
          valueWidget,
          const SizedBox(height: 1),
          Text(subLabel,
              style: GoogleFonts.inter(
                  fontSize: 10,
                  color: const Color(0xFF9CA3AF),
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildEarningsCard(s) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                s.earnings,
                style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6B7280),
                    letterSpacing: 0.5),
              ),
              GestureDetector(
                onTap: () =>
                    setState(() => _earningsVisible = !_earningsVisible),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                      color: const Color(0xFFF4F6F9),
                      borderRadius: BorderRadius.circular(6)),
                  child: Icon(
                    _earningsVisible
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFF6B7280),
                    size: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _earningsVisible ? s.rupees1840 : s.rupeesEllipsis,
            style: GoogleFonts.inter(
              fontSize: _earningsVisible ? 22 : 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF191C1E),
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ── CURRENT JOB ───────────────────────────────────────────────────────────
  Widget _buildCurrentJobSection(s) {
    return GestureDetector(
      onTap: () =>
          VoiceNavigationService.instance.speakFeature('worker_current_job'),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    s.currentJob,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191C1E),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                        color: primaryPurple, shape: BoxShape.circle),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  s.activeDispatch,
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: primaryPurple),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                    color: cardShadow, blurRadius: 10, offset: Offset(0, 3))
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1DBFF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.plumbing_rounded,
                          color: primaryPurple, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.plumbingService,
                            style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF191C1E)),
                          ),
                          Text(
                            s.amitSharma,
                            style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF6B7280)),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryPurple,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        s.onTheWay,
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: bgGray,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                color: primaryPurple, size: 13),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                s.greenwoodHeightsFlat402,
                                style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: const Color(0xFF191C1E),
                                    fontWeight: FontWeight.w500),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: tealBg,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(s.distance2_4km,
                                style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF006A61))),
                          ),
                          const SizedBox(width: 8),
                          Text(s.inMins,
                              style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF4C4452))),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const WorkerEnrouteScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(s.viewJobDetails,
                            style: GoogleFonts.inter(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(width: 6),
                        const Icon(Icons.arrow_forward_rounded, size: 14),
                      ],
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

  // ── UPCOMING BOOKING BANNER ───────────────────────────────────────────────
  Widget _buildUpcomingBookingBanner(s) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.calendar_today_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.upcomingBooking,
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
                Text(
                  s.electricalRepairToday,
                  style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: tealBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(s.oneNew,
                style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006F66))),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded,
              color: Colors.white54, size: 18),
        ],
      ),
    );
  }

  // ── NEW SERVICE REQUEST ───────────────────────────────────────────────────
  Widget _buildNewServiceRequestSection(s) {
    return GestureDetector(
      onTap: () =>
          VoiceNavigationService.instance.speakFeature('worker_new_request'),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        s.newServiceRequest,
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF191C1E)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: tealBg,
                          borderRadius: BorderRadius.circular(999)),
                      child: Text(s.oneNew,
                          style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF006F66))),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                s.coopDirect,
                style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                    letterSpacing: 0.3),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                    color: cardShadow, blurRadius: 10, offset: Offset(0, 3))
              ],
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1DBFF),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(Icons.plumbing_rounded,
                          color: primaryPurple, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  s.pipeLeakRepair,
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF191C1E)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(s.distance1_8km,
                                  style: GoogleFonts.inter(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: primaryPurple)),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.tapReplacementPipeInspection,
                            style: GoogleFonts.inter(
                                fontSize: 11,
                                color: const Color(0xFF6B7280),
                                fontWeight: FontWeight.w400),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined,
                                  color: Color(0xFF6B7280), size: 12),
                              const SizedBox(width: 4),
                              Text(s.today0200PM,
                                  style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: const Color(0xFF6B7280))),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(color: Color(0xFFF2F4F6), height: 1),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        s.estPayout,
                        style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF4C4452),
                            letterSpacing: 0.2),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WorkerServiceRequestScreen(
                              worker: {
                                'name': s.amitSharma,
                                'rating': 4.8,
                                'color': const Color(0xFF6B21A8),
                                'initials': 'AS',
                              },
                              scheduledDate: languageProvider.strings.today,
                              scheduledTime: '10:30 AM',
                              problem: s.kitchenTapLeaking,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: primaryPurple,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          s.viewRequest,
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.1),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── BOTTOM NAV ────────────────────────────────────────────────────────────
  Widget _buildBottomNav(s) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 16, offset: Offset(0, -3))
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home_rounded, s.navHome),
              _buildNavItem(1, Icons.work_outline_rounded, s.navJobs),
              _buildNavItem(
                  2, Icons.account_balance_wallet_outlined, s.navEarnings),
              _buildNavItem(3, Icons.health_and_safety_outlined, s.navWelfare),
              _buildNavItem(4, Icons.person_outline_rounded, s.navProfile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _currentIndex = index);
        if (VoiceNavigationService.instance.isVoiceNavigationActive) {
          String featureKey = 'worker_home_tab';
          switch (index) {
            case 0: featureKey = 'worker_home_tab'; break;
            case 1: featureKey = 'worker_jobs_tab'; break;
            case 2: featureKey = 'worker_earnings_tab'; break;
            case 3: featureKey = 'worker_welfare_tab'; break;
            case 4: featureKey = 'worker_profile_tab'; break;
          }
          VoiceNavigationService.instance.speakFeature(featureKey, force: true);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF1DBFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color: isSelected ? primaryPurple : const Color(0xFF9CA3AF),
                size: 22),
            const SizedBox(height: 3),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? primaryPurple : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
