import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_screen.dart';
import 'browse_services_screen.dart';
import 'choose_worker_screen.dart';
import 'ai_worker_matching_screen.dart';
import 'booking_tracking_screen.dart';
import '../../booking/views/work_purpose_screen.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import '../../booking/views/emergency_service_screen.dart';
import 'select_service_screen.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  bool _isFabExpanded = true;
  double _fabBottom = 48.0;
  double _fabRight = 16.0;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (_isFabExpanded) setState(() => _isFabExpanded = false);
      } else if (_scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        if (!_isFabExpanded) setState(() => _isFabExpanded = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 12),
                  _buildSearchBar(),
                  const SizedBox(height: 12),
                  _buildCategories(context),
                  const SizedBox(height: 12),
                  _buildEmergencyCard(context),
                  const SizedBox(height: 12),
                  _buildFeatureCards(context),
                  const SizedBox(height: 12),
                  _buildUpcomingBooking(context),
                  const SizedBox(height: 12),
                  _buildRecentBookings(),
                  const SizedBox(height: 12),
                  _buildNotificationsPreview(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: _fabBottom,
            right: _fabRight,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _fabBottom -= details.delta.dy;
                  _fabRight -= details.delta.dx;
                });
              },
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SelectServiceScreen(),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 50,
                    padding: EdgeInsets.symmetric(
                        horizontal: _isFabExpanded ? 16 : 0),
                    width: _isFabExpanded ? 170 : 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4B2183), // Dark purple
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 4)),
                      ],
                    ),
                    child: ClipRect(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const NeverScrollableScrollPhysics(),
                        child: Container(
                          width: _isFabExpanded ? 138 : 50, // 170 - 32 padding
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_isFabExpanded) ...[
                                Text(
                                  languageProvider.customerStrings.bookAService,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                  maxLines: 1,
                                ),
                                const SizedBox(width: 8),
                              ],
                              const Icon(
                                Icons.event_note_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Header ───────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Name + greeting
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                languageProvider.customerStrings.hiName('Rahul Sharma'),
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                languageProvider.customerStrings.goodMorning,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Location chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 14, color: Color(0xFF4B5563)),
              const SizedBox(width: 4),
              Text(
                languageProvider.customerStrings.puneMh,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF4B5563),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Notification bell + badge
        SizedBox(
          width: 32,
          height: 32,
          child: Stack(
            children: [
              const Positioned.fill(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Icon(Icons.notifications_none_rounded,
                      size: 26, color: Color(0xFF111827)),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '3',
                    style: GoogleFonts.inter(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Search bar ──────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              style: GoogleFonts.inter(fontSize: 13),
              decoration: InputDecoration(
                hintText: languageProvider.customerStrings.searchServicesHint,
                hintStyle: GoogleFonts.inter(
                    color: const Color(0xFF9CA3AF), fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded,
                    color: Color(0xFF9CA3AF), size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Service Categories ──────────────────────────────────────────────────
  Widget _buildCategories(BuildContext context) {
    final categories = [
      {
        'icon': Icons.grid_view_rounded,
        'label': languageProvider.customerStrings.categoryAll,
        'active': true
      },
      {
        'icon': Icons.plumbing_rounded,
        'label': languageProvider.customerStrings.categoryPlumbing,
        'active': false
      },
      {
        'icon': Icons.bolt_rounded,
        'label': languageProvider.customerStrings.categoryElectrical,
        'active': false
      },
      {
        'icon': Icons.handyman_rounded,
        'label': languageProvider.customerStrings.categoryCarpentry,
        'active': false
      },
      {
        'icon': Icons.format_paint_rounded,
        'label': languageProvider.customerStrings.categoryPainting,
        'active': false
      },
      {
        'icon': Icons.more_horiz_rounded,
        'label': languageProvider.customerStrings.categoryMore,
        'active': false
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: categories.asMap().entries.map((entry) {
          final i = entry.key;
          final cat = entry.value;
          final isActive = cat['active'] as bool;
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                final Map<String, Map<String, dynamic>> predefinedServices = {
                  'Plumbing': {
                    'icon': Icons.plumbing_rounded,
                    'bg': const Color(0xFFEBF0FF),
                    'iconColor': const Color(0xFF3812A6),
                    'name': languageProvider.customerStrings
                        .serviceNameOf('plumbing'),
                    'desc': languageProvider.customerStrings.plumbingDesc,
                    'price': '₹399',
                  },
                  'Electrical': {
                    'icon': Icons.bolt_rounded,
                    'bg': const Color(0xFFFFF7ED),
                    'iconColor': const Color(0xFFEA580C),
                    'name': languageProvider.customerStrings
                        .serviceNameOf('electrical'),
                    'desc': languageProvider.customerStrings.electricalDesc,
                    'price': '₹499',
                  },
                  'Carpentry': {
                    'icon': Icons.handyman_rounded,
                    'bg': const Color(0xFFF0FDF4),
                    'iconColor': const Color(0xFF16A34A),
                    'name': languageProvider.customerStrings
                        .serviceNameOf('carpentry'),
                    'desc': languageProvider.customerStrings.carpentryDesc,
                    'price': '₹449',
                  },
                  'Painting': {
                    'icon': Icons.format_paint_rounded,
                    'bg': const Color(0xFFFDF2F8),
                    'iconColor': const Color(0xFFDB2777),
                    'name': languageProvider.customerStrings
                        .serviceNameOf('painting'),
                    'desc': languageProvider.customerStrings.paintingDesc,
                    'price': '₹599',
                  },
                };

                if (predefinedServices.containsKey(cat['label'])) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChooseWorkerScreen(
                        service: predefinedServices[cat['label']]!,
                      ),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BrowseServicesScreen(initialCategory: i),
                    ),
                  );
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFFF3E8FF)
                          : const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isActive
                            ? const Color(0xFFE9D5FF)
                            : const Color(0xFFE5E7EB),
                      ),
                    ),
                    child: Icon(
                      cat['icon'] as IconData,
                      color: isActive
                          ? const Color(0xFF3812A6)
                          : const Color(0xFF4B5563),
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat['label'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? const Color(0xFF3812A6)
                          : const Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Upcoming Booking card ───────────────────────────────────────────────
  Widget _buildUpcomingBooking(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const BookingTrackingScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF3F4F6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    languageProvider.customerStrings.upcomingBooking,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  languageProvider.customerStrings.viewAllAlt,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Worker row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF3F4F6),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/plumber_avatar.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              languageProvider.customerStrings
                                  .serviceNameOf('plumbing'),
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF111827),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              languageProvider.customerStrings.confirmed,
                              style: GoogleFonts.inter(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF15803D),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Suresh Kumar',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined,
                              size: 12, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              '28 May 2025, 10:00 AM',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: const Color(0xFF4B5563),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 12, color: Color(0xFF9CA3AF)),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              'Green Park Society, Pune',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: const Color(0xFF4B5563),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Call / Chat buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _actionIconBtn(Icons.phone_outlined),
                const SizedBox(width: 10),
                _actionIconBtn(Icons.chat_bubble_outline_rounded, onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              const ChatScreen(workerName: 'Ramesh Kumar')));
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionIconBtn(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF4B5563), size: 18),
      ),
    );
  }

  // ─── Emergency Card ────────────────────────────────────────────────────────
  Widget _buildEmergencyCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (VoiceNavigationService.instance.isVoiceNavigationActive) {
          VoiceNavigationService.instance
              .speakFeature('emergency_service', force: true);
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const EmergencyServiceScreen(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF5F5), // Light pinkish red
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFE4E6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  languageProvider.customerStrings.emergency,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFDC2626),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.emergency, color: Color(0xFFDC2626), size: 18),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    languageProvider.customerStrings.urgentHelpText,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFF111827),
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EmergencyServiceScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    languageProvider.customerStrings.requestNow,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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

  // ─── Feature Cards ─────────────────────────────────────────────────────────
  Widget _buildFeatureCards(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bulk Booking
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (VoiceNavigationService.instance.isVoiceNavigationActive) {
                  VoiceNavigationService.instance
                      .speakFeature('bulk_booking', force: true);
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WorkPurposeScreen(),
                  ),
                );
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF), // Very soft blue
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFC7D2FE)),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                languageProvider.customerStrings.bulkBooking,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color:
                                      const Color(0xFF1E3A8A), // Dark blue text
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Color(0xFF4F46E5), // Indigo blue
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.people_alt_rounded,
                                  color: Colors.white, size: 20),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const WorkPurposeScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(
                                  0xFF001489), // Deep blue for button
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              languageProvider.customerStrings.bookNow,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      bottom: -10,
                      right: -10,
                      child: IgnorePointer(
                        child: Icon(
                          Icons.groups_rounded,
                          size: 70,
                          color: const Color(0xFF4F46E5).withValues(alpha: 0.1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // AI Worker Matching
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (VoiceNavigationService.instance.isVoiceNavigationActive) {
                  VoiceNavigationService.instance
                      .speakFeature('ai_matching', force: true);
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AiWorkerMatchingScreen(),
                  ),
                );
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4), // Light green
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFDCFCE7)),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                languageProvider.customerStrings.autoMatch,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(
                                      0xFF065F46), // Dark green text
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Color(0xFF059669), // Green icon bg
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.psychology_rounded,
                                  color: Colors.white, size: 20),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const AiWorkerMatchingScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF059669), // Dark green
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              languageProvider.customerStrings.findBestMatch,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      bottom: -10,
                      right: -10,
                      child: IgnorePointer(
                        child: Icon(
                          Icons.memory_rounded,
                          size: 70,
                          color: const Color(0xFF059669).withValues(alpha: 0.1),
                        ),
                      ),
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

  // ─── Recent Bookings ─────────────────────────────────────────────────────
  Widget _buildRecentBookings() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                languageProvider.customerStrings.recentBookings,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              languageProvider.customerStrings.viewAllAlt,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF3F4F6)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.format_paint_rounded,
                    color: Color(0xFF4B2183), size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      languageProvider.customerStrings.wallPainting,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Ramesh Paints',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            size: 10, color: Color(0xFF9CA3AF)),
                        const SizedBox(width: 4),
                        Text(
                          '20 May 2025',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: const Color(0xFF4B5563),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            languageProvider.customerStrings.completed,
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF15803D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '₹1,800',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded,
                      size: 16, color: Color(0xFF9CA3AF)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Notifications ───────────────────────────────────────────────────────
  Widget _buildNotificationsPreview() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                languageProvider.customerStrings.notifications,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              languageProvider.customerStrings.viewAllAlt,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFDBEAFE)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFDBEAFE),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_active_rounded,
                    color: Color(0xFF2563EB), size: 16),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF111827),
                        ),
                        children: [
                          TextSpan(
                              text: languageProvider
                                  .customerStrings.yourBookingWith),
                          TextSpan(
                            text: 'Suresh Kumar',
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF111827)),
                          ),
                          TextSpan(
                              text:
                                  languageProvider.customerStrings.isConfirmed),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '28 May 2025, 10:00 AM',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: const Color(0xFF6B7280),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          languageProvider.customerStrings.num2mAgo,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF9CA3AF),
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
      ],
    );
  }
}
