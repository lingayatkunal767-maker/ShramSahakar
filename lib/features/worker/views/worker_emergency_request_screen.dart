import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerEmergencyRequestScreen extends StatefulWidget {
  const WorkerEmergencyRequestScreen({super.key});

  @override
  State<WorkerEmergencyRequestScreen> createState() =>
      _WorkerEmergencyRequestScreenState();
}

class _WorkerEmergencyRequestScreenState
    extends State<WorkerEmergencyRequestScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  int _secondsRemaining = 30; // countdown to auto-decline

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseAnimation =
        Tween<double>(begin: 0.95, end: 1.05).animate(_pulseController);

    // Countdown timer
    _startCountdown();
  }

  void _startCountdown() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => _secondsRemaining--);
      if (_secondsRemaining <= 0) {
        _onDecline();
        return false;
      }
      return true;
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _onAccept() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _buildAcceptSheet(),
    );
  }

  void _onDecline() {
    if (!mounted) return;
    Navigator.pop(context);
  }

  Widget _buildAcceptSheet() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFD1FAE5),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle_outline,
                color: Color(0xFF059669), size: 40),
          ),
          const SizedBox(height: 16),
          Text(
            s.requestAccepted,
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          Text(
            'Head to the customer location immediately.\nRohit Sharma has been notified.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                fontSize: 14, color: const Color(0xFF64748B), height: 1.5),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // close sheet
                Navigator.pop(context); // go back to home
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D1065),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Text(
                s.goToNavigation,
                style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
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
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // ── AppBar ────────────────────────────────────────────────────
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Color(0xFF0F172A), size: 20),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          languageProvider.strings.emergencyRequest,
                          style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF0F172A)),
                        ),
                        Text(
                          s.urgentServiceNeeded,
                          style: GoogleFonts.inter(
                              fontSize: 12, color: const Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                  // High Priority Chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEDD5),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt,
                            color: Color(0xFFEA580C), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          s.highPriority,
                          style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFEA580C)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Scrollable Body ───────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // ── Alert Card ──────────────────────────────────────
                    _buildAlertCard(),
                    const SizedBox(height: 16),

                    // ── Customer Info Card ──────────────────────────────
                    _buildCustomerCard(),
                    const SizedBox(height: 16),

                    // ── Map Card ───────────────────────────────────────
                    _buildMapCard(),
                    const SizedBox(height: 16),

                    // ── Contact Buttons ────────────────────────────────
                    _buildContactButtons(),
                    const SizedBox(height: 16),

                    // ── Important Notes ────────────────────────────────
                    _buildImportantNotes(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // ── Bottom Buttons ─────────────────────────────────────────────────
      bottomNavigationBar: _buildBottomButtons(),
    );
  }

  // ── Alert Banner ──────────────────────────────────────────────────────────
  Widget _buildAlertCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pulsing icon
          ScaleTransition(
            scale: _pulseAnimation,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFBA1A1A),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFBA1A1A).withValues(alpha: 0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(Icons.campaign_rounded,
                  color: Colors.white, size: 24),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      languageProvider.strings.emergencyRequest,
                      style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFBA1A1A)),
                    ),
                    Text(
                      s.justNow,
                      style: GoogleFonts.inter(
                          fontSize: 11, color: const Color(0xFF94A3B8)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'A customer needs immediate service.\nPlease respond as soon as possible.',
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFF7F1D1D),
                      height: 1.5),
                ),
                const SizedBox(height: 10),
                // Countdown bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          s.autoDeclineIn,
                          style: GoogleFonts.inter(
                              fontSize: 11, color: const Color(0xFFBA1A1A)),
                        ),
                        Text(
                          s.autoDeclineSec(_secondsRemaining),
                          style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFBA1A1A)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: _secondsRemaining / 30,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFFFCDD2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFFBA1A1A)),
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

  // ── Customer Info Card ────────────────────────────────────────────────────
  Widget _buildCustomerCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Profile row
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE0E7FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person,
                        color: Color(0xFF4338CA), size: 30),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFF059669),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.check,
                          color: Colors.white, size: 10),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            s.rohitSharma,
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0F172A)),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.verified,
                            color: Color(0xFF059669), size: 18),
                      ],
                    ),
                    Text(
                      languageProvider.strings.customer,
                      style: GoogleFonts.inter(
                          fontSize: 12, color: const Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 4),
                    // Star rating
                    Row(
                      children: [
                        ...List.generate(
                            4,
                            (_) => const Icon(Icons.star,
                                color: Color(0xFFF59E0B), size: 14)),
                        const Icon(Icons.star_half,
                            color: Color(0xFFF59E0B), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          s.rating4_5,
                          style: GoogleFonts.inter(
                              fontSize: 12, color: const Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF1F5F9), height: 1),
          const SizedBox(height: 16),

          // Phone
          _buildInfoRow(
            icon: Icons.phone_rounded,
            iconColor: const Color(0xFF7E22CE),
            iconBg: const Color(0xFFF3E8FF),
            label: s.phoneNumberLabel,
            value: s.phoneDummy,
          ),
          const SizedBox(height: 14),

          // Address
          _buildInfoRow(
            icon: Icons.location_on_rounded,
            iconColor: const Color(0xFF7E22CE),
            iconBg: const Color(0xFFF3E8FF),
            label: languageProvider.strings.address,
            value:
                'Greenwood Heights, Flat 402,\nSector 12, Mumbai - 400012',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration:
              BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                    fontSize: 11, color: const Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0F172A),
                    height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Map Card ──────────────────────────────────────────────────────────────
  Widget _buildMapCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Location Header
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.location_on_rounded,
                    color: Color(0xFFBA1A1A), size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.customerLocation,
                        style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0F172A)),
                      ),
                      Text(
                        s.greenwoodHeightsOnly,
                        style: GoogleFonts.inter(
                            fontSize: 11, color: const Color(0xFF64748B)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right,
                    color: Color(0xFF94A3B8), size: 20),
              ],
            ),
          ),
          // Static map placeholder (teal/green map look)
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFD6E8D4),
            ),
            child: Stack(
              children: [
                // Road
                Positioned(
                  top: 60,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 30,
                    color: const Color(0xFFE8B960),
                  ),
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 110,
                  child: Container(
                    width: 22,
                    color: const Color(0xFFC8D9C6),
                  ),
                ),
                // Building blocks
                Positioned(
                  top: 10,
                  left: 20,
                  child: Container(
                      width: 70,
                      height: 40,
                      decoration: BoxDecoration(
                          color: const Color(0xFFB5CEBB),
                          borderRadius: BorderRadius.circular(4))),
                ),
                Positioned(
                  top: 100,
                  right: 30,
                  child: Container(
                      width: 80,
                      height: 50,
                      decoration: BoxDecoration(
                          color: const Color(0xFFB5CEBB),
                          borderRadius: BorderRadius.circular(4))),
                ),
                // "City Hospital" label
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.local_hospital,
                            color: Color(0xFFBA1A1A), size: 12),
                        const SizedBox(width: 4),
                        Text(
                          'City Hospital',
                          style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0F172A)),
                        ),
                      ],
                    ),
                  ),
                ),
                // Pin
                const Positioned(
                  top: 60,
                  left: 130,
                  child: Icon(Icons.location_on,
                      color: Color(0xFFBA1A1A), size: 40),
                ),
                // "Greenwood Heights" label
                Positioned(
                  top: 100,
                  left: 140,
                  child: Text(
                    'Greenwood\nHeights',
                    style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E3A2F)),
                  ),
                ),
                // Sector 12 label
                Positioned(
                  bottom: 10,
                  left: 20,
                  child: Text(
                    'Sector 12',
                    style: GoogleFonts.inter(
                        fontSize: 10, color: const Color(0xFF475569)),
                  ),
                ),
                // Locate me button
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: const Icon(Icons.my_location,
                        color: Color(0xFF4338CA), size: 18),
                  ),
                ),
                // Google branding
                Positioned(
                  bottom: 6,
                  left: 6,
                  child: Text(
                    'Google',
                    style: GoogleFonts.inter(
                        fontSize: 10, color: const Color(0xFF64748B)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Contact Buttons ───────────────────────────────────────────────────────
  Widget _buildContactButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildContactBtn(
            icon: Icons.phone_rounded,
            iconBg: const Color(0xFFDCFCE7),
            iconColor: const Color(0xFF059669),
            label: languageProvider.strings.callCustomer,
            sub: '+91 98765 43210',
            onTap: () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildContactBtn(
            icon: Icons.chat_bubble_outline_rounded,
            iconBg: const Color(0xFFF3E8FF),
            iconColor: const Color(0xFF7E22CE),
            label: languageProvider.strings.messageCustomer,
            sub: s.quickMessage,
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildContactBtn({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String sub,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration:
                  BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: iconColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    sub,
                    style: GoogleFonts.inter(
                        fontSize: 10, color: const Color(0xFF94A3B8)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Important Notes ───────────────────────────────────────────────────────
  Widget _buildImportantNotes() {
    final notes = [
      (
        Icons.warning_amber_rounded,
        const Color(0xFFF59E0B),
        const Color(0xFFFFFBEB),
        s.carryFullToolkit,
        s.emergencyJobsRequire,
      ),
      (
        Icons.health_and_safety_outlined,
        const Color(0xFF059669),
        const Color(0xFFECFDF5),
        languageProvider.strings.safetyFirst,
        languageProvider.strings.safetyFirstDesc,
      ),
      (
        Icons.info_outline,
        const Color(0xFF2563EB),
        const Color(0xFFEFF6FF),
        languageProvider.strings.documentJob,
        languageProvider.strings.documentJobDesc,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          languageProvider.strings.beforeYouGo,
          style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF64748B),
              letterSpacing: 0.5),
        ),
        const SizedBox(height: 10),
        ...notes.map((n) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: n.$3,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(n.$1, color: n.$2, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n.$4,
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0F172A)),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            n.$5,
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                color: const Color(0xFF475569),
                                height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  // ── Bottom Accept/Decline Buttons ─────────────────────────────────────────
  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Decline
          Expanded(
            child: GestureDetector(
              onTap: _onDecline,
              child: Container(
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1F2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFFECACA)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.close_rounded,
                        color: Color(0xFFBA1A1A), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      languageProvider.strings.decline,
                      style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFBA1A1A)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Accept
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: _onAccept,
              child: Container(
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D1065),
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4C1D95), Color(0xFF2D1065)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      languageProvider.strings.accept,
                      style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
