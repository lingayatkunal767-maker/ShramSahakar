import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_emergency_screen.dart';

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

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color tealBg = Color(0xFF86F2E4);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenColor = Color(0xFF059669);
  static const Color cardShadow = Color(0x0A000000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      body: _currentIndex == 4
          ? const WorkerProfileScreen()
          : _currentIndex == 3
              ? WorkerWelfareScreen(
                  onBack: () => setState(() => _currentIndex = 0),
                )
              : SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      _buildAppBar(),
                      const SizedBox(height: 18),
                      _buildGreeting(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(flex: 3, child: _buildAvailabilityCard()),
                          const SizedBox(width: 10),
                          Expanded(flex: 2, child: _buildEmergencyJobsCard()),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildTodaysSummary(),
                      const SizedBox(height: 20),
                      _buildCurrentJobSection(),
                      const SizedBox(height: 20),
                      _buildUpcomingBookingBanner(),
                      const SizedBox(height: 20),
                      _buildNewServiceRequestSection(),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),
      bottomNavigationBar: _buildBottomNav(),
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
                      'SERVICES',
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
                  'Society Member Co-op',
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
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerEmergencyScreen()));
              },
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF0000), // Vibrant Emergency Red
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [BoxShadow(color: const Color(0xFFFF0000).withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: const Center(
                  child: Text(
                    'SOS',
                    style: TextStyle(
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
  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good morning, Ramesh 👋',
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
              const Icon(Icons.verified_rounded, color: Color(0xFF006F66), size: 14),
              const SizedBox(width: 5),
              Text(
                'Verified Worker Member',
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
  Widget _buildAvailabilityCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Availability',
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
                      ? [BoxShadow(color: greenColor.withValues(alpha: 0.4), blurRadius: 4, spreadRadius: 1)]
                      : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _isAvailable ? 'Online' : 'Offline',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _isAvailable ? greenColor : const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── EMERGENCY JOBS CARD ───────────────────────────────────────────────────
  Widget _buildEmergencyJobsCard() {
    return GestureDetector(
      onTap: () {
        if (_emergencyMode) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const WorkerEmergencyRequestScreen(),
            ),
          );
        } else {
          setState(() => _emergencyMode = true);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: _emergencyMode ? const Color(0xFFEF4444) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _emergencyMode ? const Color(0xFFDC2626) : const Color(0xFFFFE4E1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: _emergencyMode
                  ? const Color(0xFFEF4444).withValues(alpha: 0.3)
                  : cardShadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.campaign_rounded,
              color: _emergencyMode ? Colors.white : const Color(0xFFEF4444),
              size: 22,
            ),
            const SizedBox(height: 10),
            Text(
              'Emergency',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _emergencyMode ? Colors.white : const Color(0xFFEF4444),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              _emergencyMode ? 'Active' : 'Standby',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _emergencyMode ? const Color(0xFFFFE4E1) : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── TODAY'S SUMMARY ───────────────────────────────────────────────────────
  Widget _buildTodaysSummary() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Today's Summary",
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
                'Shift: 09:00 - 18:00',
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
              Expanded(child: _buildSummaryCard(
                label: 'Jobs',
                icon: Icons.assignment_outlined,
                iconColor: primaryPurple,
                valueWidget: Text(
                  '2',
                  style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, color: const Color(0xFF191C1E), letterSpacing: -1),
                ),
                subLabel: 'Assigned',
                accent: const Color(0xFFF1DBFF),
              )),
              const SizedBox(width: 10),
              Expanded(child: _buildSummaryCard(
                label: 'Done',
                icon: Icons.check_circle_outline_rounded,
                iconColor: const Color(0xFF006A61),
                valueWidget: Text(
                  '1',
                  style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, color: const Color(0xFF006A61), letterSpacing: -1),
                ),
                subLabel: 'Completed',
                accent: const Color(0xFFDCFDF6),
              )),
              const SizedBox(width: 10),
              Expanded(child: _buildEarningsCard()),
            ],
          ),
        ),
      ],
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
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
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
                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF6B7280), letterSpacing: 0.5),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(6)),
                child: Icon(icon, color: iconColor, size: 13),
              ),
            ],
          ),
          const SizedBox(height: 6),
          valueWidget,
          const SizedBox(height: 1),
          Text(subLabel, style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Earnings',
                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF6B7280), letterSpacing: 0.5),
              ),
              GestureDetector(
                onTap: () => setState(() => _earningsVisible = !_earningsVisible),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(color: const Color(0xFFF4F6F9), borderRadius: BorderRadius.circular(6)),
                  child: Icon(
                    _earningsVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: const Color(0xFF6B7280),
                    size: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _earningsVisible ? '₹1,840' : '₹ ···',
            style: GoogleFonts.inter(
              fontSize: _earningsVisible ? 22 : 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF191C1E),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            '+ Dividend pool',
            style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61)),
          ),
        ],
      ),
    );
  }

  // ── CURRENT JOB ───────────────────────────────────────────────────────────
  Widget _buildCurrentJobSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  'Current Job',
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
                  decoration: const BoxDecoration(color: primaryPurple, shape: BoxShape.circle),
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
                'Active dispatch',
                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: primaryPurple),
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
            boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 10, offset: Offset(0, 3))],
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
                    child: const Icon(Icons.plumbing_rounded, color: primaryPurple, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Plumbing Service',
                          style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                        ),
                        Text(
                          'Amit Sharma',
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: primaryPurple,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'On The Way',
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: bgGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: primaryPurple, size: 13),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              'Greenwood Heights, Flat 402',
                              style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF191C1E), fontWeight: FontWeight.w500),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: tealBg,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text('2.4 km', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                        ),
                        const SizedBox(width: 8),
                        Text('In 18 mins', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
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
                      MaterialPageRoute(builder: (_) => const WorkerEnrouteScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('View Job Details', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700)),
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
    );
  }

  // ── UPCOMING BOOKING BANNER ───────────────────────────────────────────────
  Widget _buildUpcomingBookingBanner() {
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
            child: const Icon(Icons.calendar_today_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upcoming Booking',
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white),
                ),
                Text(
                  'Electrical Repair  ·  Today, 02:00 PM',
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, color: Colors.white.withValues(alpha: 0.7)),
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
            child: Text('1 new', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006F66))),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded, color: Colors.white54, size: 18),
        ],
      ),
    );
  }

  // ── NEW SERVICE REQUEST ───────────────────────────────────────────────────
  Widget _buildNewServiceRequestSection() {
    return Column(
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
                      'New Service Request',
                      style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: tealBg, borderRadius: BorderRadius.circular(999)),
                    child: Text('1 new', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006F66))),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Co-op Direct',
              style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: primaryPurple, letterSpacing: 0.3),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 10, offset: Offset(0, 3))],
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
                    child: const Icon(Icons.electrical_services_rounded, color: primaryPurple, size: 22),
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
                                'Electrical Repair',
                                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('1.8 km', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: primaryPurple)),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Socket Replacement & Breaker Check',
                          style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280), fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today_outlined, color: Color(0xFF6B7280), size: 12),
                            const SizedBox(width: 4),
                            Text('Today, 02:00 PM', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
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
                      'Est. Payout: Standard rate',
                      style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF4C4452), letterSpacing: 0.2),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorkerServiceRequestScreen(
                            worker: {
                              'name': 'Amit Sharma',
                              'rating': 4.8,
                              'color': Color(0xFF6B21A8),
                              'initials': 'AS',
                            },
                            scheduledDate: 'Today',
                            scheduledTime: '10:30 AM',
                            problem: 'Kitchen tap is leaking constantly and water pressure is fluctuating. Needs urgent inspection and replacement if required.',
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: primaryPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'View Request',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.1),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── BOTTOM NAV ────────────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color(0x0D000000), blurRadius: 16, offset: Offset(0, -3))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home_rounded, 'Home'),
              _buildNavItem(1, Icons.work_outline_rounded, 'Jobs'),
              _buildNavItem(2, Icons.account_balance_wallet_outlined, 'Earnings'),
              _buildNavItem(3, Icons.health_and_safety_outlined, 'Welfare'),
              _buildNavItem(4, Icons.person_outline_rounded, 'Profile'),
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
        if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerJobsScreen()));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerEarningsScreen()));
        } else {
          setState(() => _currentIndex = index);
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
            Icon(icon, color: isSelected ? primaryPurple : const Color(0xFF9CA3AF), size: 22),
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
