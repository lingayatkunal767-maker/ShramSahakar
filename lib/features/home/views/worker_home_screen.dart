import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../worker/views/worker_service_request_screen.dart';
import '../../worker/views/worker_enroute_screen.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  bool _isAvailable = true;
  bool _earningsVisible = false;
  int _currentIndex = 0;

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color tealBg = Color(0xFF86F2E4);
  static const Color bgGray = Color(0xFFF7F9FB);
  static const Color greenColor = Color(0xFF059669);
  static const Color cardShadow = Color(0x0D000000);

  @override
  Widget build(BuildContext context) {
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
                const SizedBox(height: 12),

                // ── TOP APP BAR ──────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        // Logo
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: primaryPurple,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.handshake_rounded, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 10),
                        // Brand name + subtitle
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'SERVICES',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: const Color(0xFF191C1E),
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                const SizedBox(width: 6),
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
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Society Member Co-op',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: const Color(0xFF4C4452),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Actions
                    Row(
                      children: [
                        // Notification bell
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Icon(Icons.notifications_none_rounded, color: Color(0xFF191C1E), size: 22),
                              Positioned(
                                top: 10,
                                right: 10,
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
                        // Avatar
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6E8EA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            'assets/images/worker_avatar_1788590346163.jpg',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.person, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ── GREETING ─────────────────────────────────────────────
                Text(
                  'Good morning, Ramesh',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: tealBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_rounded, color: Color(0xFF006F66), size: 14),
                      const SizedBox(width: 6),
                      Text(
                        'Verified Worker Member',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF006F66),
                          letterSpacing: 0.44,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── AVAILABILITY CARD ────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: greenColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Your Availability',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF191C1E),
                                ),
                              ),
                              if (_isAvailable)
                                Text(
                                  'Online & Accepting Jobs',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: greenColor,
                                  ),
                                )
                              else
                                Text(
                                  'Offline',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      Switch(
                        value: _isAvailable,
                        onChanged: (val) => setState(() => _isAvailable = val),
                        activeThumbColor: Colors.white,
                        activeTrackColor: const Color(0xFF006A61),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xFFD1D5DB),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── TODAY'S SUMMARY HEADER ────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today's Summary",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF191C1E),
                        letterSpacing: 0.13,
                      ),
                    ),
                    Text(
                      'Shift: 09:00 - 18:00',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ── SUMMARY CARDS (3 equal columns) ─────────────────────
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Jobs card
                      Expanded(child: _buildSummaryCard(
                        label: 'Jobs',
                        icon: Icons.assignment_outlined,
                        iconColor: primaryPurple,
                        valueWidget: Text(
                          '2',
                          style: GoogleFonts.inter(fontSize: 34, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E), letterSpacing: -0.72),
                        ),
                        subLabel: 'Assigned',
                      )),
                      const SizedBox(width: 10),
                      // Done card
                      Expanded(child: _buildSummaryCard(
                        label: 'Done',
                        icon: Icons.check_circle_outline_rounded,
                        iconColor: const Color(0xFF006A61),
                        valueWidget: Text(
                          '1',
                          style: GoogleFonts.inter(fontSize: 34, fontWeight: FontWeight.w700, color: const Color(0xFF006A61), letterSpacing: -0.72),
                        ),
                        subLabel: 'Completed',
                      )),
                      const SizedBox(width: 10),
                      // Earnings card
                      Expanded(child: _buildEarningsCard()),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── CURRENT JOB HEADER ───────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Current Job',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF191C1E),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: primaryPurple, shape: BoxShape.circle),
                        ),
                      ],
                    ),
                    Text(
                      'Active dispatch',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                        letterSpacing: 0.44,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ── CURRENT JOB CARD ──────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
                  ),
                  child: Column(
                    children: [
                      // Service info row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1DBFF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.plumbing_rounded, color: primaryPurple, size: 26),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Plumbing Service',
                                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Amit Sharma',
                                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF4C4452)),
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
                              style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.44),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Location / Time info box
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: bgGray,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined, color: primaryPurple, size: 14),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          'Greenwood Heights, Flat 402',
                                          style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF191C1E)),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: tealBg,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    '2.4 km away',
                                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF006A61), letterSpacing: 0.44),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.access_time_rounded, color: primaryPurple, size: 14),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Slot: 10:30 AM',
                                      style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF191C1E)),
                                    ),
                                  ],
                                ),
                                Text(
                                  'In 18 mins',
                                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Call + View Job buttons
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE6E8EA),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.phone_outlined, color: Color(0xFF191C1E), size: 20),
                              onPressed: () {},
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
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
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'View Job',
                                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.15),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ── NEW SERVICE REQUEST HEADER ─────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              'New Service Request',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF191C1E),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: tealBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '1 new',
                              style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF006F66)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Co-op Direct',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                        letterSpacing: 0.44,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ── NEW SERVICE REQUEST CARD ───────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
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
                              borderRadius: BorderRadius.circular(12),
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
                                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '1.8 km',
                                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: primaryPurple),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Socket Replacement & Breaker Check',
                                  style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4C4452)),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today_outlined, color: Color(0xFF4C4452), size: 13),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Today, 02:00 PM',
                                      style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4C4452)),
                                    ),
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
                              'Est. Payout: Verified standard rate',
                              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452), letterSpacing: 0.44),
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
                                color: const Color(0xFFE6E8EA),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'View Request',
                                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E), letterSpacing: 0.13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),

      // ── BOTTOM NAV BAR ─────────────────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, -2))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'Home'),
                _buildNavItem(1, Icons.work_outline_rounded, 'Jobs'),
                _buildNavItem(2, Icons.calendar_month_outlined, 'Schedule'),
                _buildNavItem(3, Icons.account_balance_wallet_outlined, 'Earnings'),
                _buildNavItem(4, Icons.person_outline_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String label,
    required IconData icon,
    required Color iconColor,
    required Widget valueWidget,
    required String subLabel,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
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
                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452), letterSpacing: 0.44),
              ),
              Icon(icon, color: iconColor, size: 15),
            ],
          ),
          const SizedBox(height: 4),
          valueWidget,
          const SizedBox(height: 2),
          Text(
            subLabel,
            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4C4452)),
          ),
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
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 1))],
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
                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452), letterSpacing: 0.44),
              ),
              GestureDetector(
                onTap: () => setState(() => _earningsVisible = !_earningsVisible),
                child: Icon(
                  _earningsVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: const Color(0xFF4C4452),
                  size: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _earningsVisible ? '₹1,840' : '₹ _ _ _',
            style: GoogleFonts.inter(
              fontSize: _earningsVisible ? 22 : 22,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF191C1E),
              letterSpacing: _earningsVisible ? -0.5 : 2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '+ Dividend pool',
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF006A61)),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    final color = isSelected ? primaryPurple : const Color(0xFF9CA3AF);
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        color: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 3),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
