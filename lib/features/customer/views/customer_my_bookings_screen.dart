import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_tracking_screen.dart';

class CustomerMyBookingsScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const CustomerMyBookingsScreen({super.key, this.onBack});

  @override
  State<CustomerMyBookingsScreen> createState() => _CustomerMyBookingsScreenState();
}

class _CustomerMyBookingsScreenState extends State<CustomerMyBookingsScreen> {
  bool _isUpcoming = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
            _buildSegmentedControl(),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 80),
                child: _isUpcoming ? _buildUpcomingSection() : _buildHistorySection(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                if (widget.onBack != null)
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
                    onPressed: widget.onBack,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                if (widget.onBack != null) const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.customerStrings.myBookings,
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(languageProvider.customerStrings.viewAndManageAllYourBookings,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Stack(
            children: [
              const Icon(Icons.notifications_none, size: 28, color: Color(0xFF111827)),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444), // Red badge
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '3',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB), // Very light grey bg
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isUpcoming = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _isUpcoming ? const Color(0xFFF5F3FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(languageProvider.customerStrings.upcoming,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: _isUpcoming ? FontWeight.w700 : FontWeight.w500,
                      color: _isUpcoming ? const Color(0xFF4C1D95) : const Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isUpcoming = false),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: !_isUpcoming ? const Color(0xFFF5F3FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(languageProvider.customerStrings.history,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: !_isUpcoming ? FontWeight.w700 : FontWeight.w500,
                      color: !_isUpcoming ? const Color(0xFF4C1D95) : const Color(0xFF6B7280),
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

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          Row(
            children: [
              Text(languageProvider.customerStrings.viewAll,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF4C1D95), // Deep purple
                ),
              ),
              const Icon(Icons.chevron_right, size: 16, color: Color(0xFF4C1D95)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingSection() {
    return Column(
      children: [
        _buildSectionHeader(languageProvider.customerStrings.upcomingBookings),
        _buildBookingCard(
          isUpcoming: true,
          serviceName: 'Plumbing Service',
          providerName: 'Suresh Kumar',
          status: 'Confirmed',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          date: '28 May 2025, 10:00 AM',
          location: 'Green Park Society, Pune',
          progressStep: 1, // 0 = none, 1 = confirmed, 2 = on way, 3 = progress, 4 = complete
          primaryActionText: languageProvider.customerStrings.trackLive,
        ),
        const SizedBox(height: 16),
        _buildBookingCard(
          isUpcoming: true,
          serviceName: 'Electrical Service',
          providerName: 'Ramesh Patil',
          status: 'Confirmed',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          date: '29 May 2025, 02:00 PM',
          location: 'Shanti Nagar, Pune',
          progressStep: 1,
          primaryActionText: languageProvider.customerStrings.trackLive,
        ),
      ],
    );
  }

  Widget _buildHistorySection() {
    return Column(
      children: [
        _buildSectionHeader(languageProvider.customerStrings.bookingHistory),
        _buildBookingCard(
          isUpcoming: false,
          serviceName: 'Carpentry Service',
          providerName: 'Akash Verma',
          status: 'Completed',
          statusColor: const Color(0xFFD1FAE5), // Same green
          statusTextColor: const Color(0xFF047857),
          date: '25 May 2025, 11:00 AM',
          location: 'Silver Oak Apartments, Pune',
          rating: 4.8,
          primaryActionText: languageProvider.customerStrings.bookAgain,
        ),
        const SizedBox(height: 16),
        _buildBookingCard(
          isUpcoming: false,
          serviceName: 'Cleaning Service',
          providerName: 'Mahesh Verma',
          status: 'Completed',
          statusColor: const Color(0xFFD1FAE5),
          statusTextColor: const Color(0xFF047857),
          date: '22 May 2025, 09:30 AM',
          location: 'Pune', // Mocking short location
          rating: 4.6,
          primaryActionText: languageProvider.customerStrings.bookAgain,
        ),
      ],
    );
  }

  Widget _buildBookingCard({
    required bool isUpcoming,
    required String serviceName,
    required String providerName,
    required String status,
    required Color statusColor,
    required Color statusTextColor,
    required String date,
    required String location,
    int? progressStep,
    double? rating,
    required String primaryActionText,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar mockup
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: Color(0xFFE5E7EB),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Color(0xFF9CA3AF), size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      serviceName,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      providerName,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, color: Color(0xFF9CA3AF), size: 14),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            date,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, color: Color(0xFF9CA3AF), size: 14),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            location,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (rating != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          ...List.generate(5, (index) => Icon(
                            index < rating.floor() ? Icons.star : Icons.star_half,
                            color: const Color(0xFFFBBF24), // Yellow
                            size: 14,
                          )),
                          const SizedBox(width: 6),
                          Text(
                            rating.toString(),
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF111827),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: statusTextColor,
                  ),
                ),
              ),
            ],
          ),
          if (isUpcoming && progressStep != null) ...[
            const SizedBox(height: 20),
            _buildProgressTracker(progressStep),
          ],
          const SizedBox(height: 20),
          _buildActionButtonsRow(primaryActionText),
        ],
      ),
    );
  }

  Widget _buildProgressTracker(int step) {
    return Row(
      children: [
        _buildProgressStep(Icons.check, languageProvider.customerStrings.statusNameOf('confirmed'), step >= 1),
        Expanded(child: _buildProgressDivider(step >= 2)),
        _buildProgressStep(Icons.local_shipping_outlined, languageProvider.customerStrings.onTheWay, step >= 2),
        Expanded(child: _buildProgressDivider(step >= 3)),
        _buildProgressStep(Icons.build_outlined, languageProvider.customerStrings.inProgress, step >= 3),
        Expanded(child: _buildProgressDivider(step >= 4)),
        _buildProgressStep(Icons.check_circle_outline, languageProvider.customerStrings.statusNameOf('completed'), step >= 4),
      ],
    );
  }

  Widget _buildProgressStep(IconData icon, String label, bool isActive) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF7E22CE) : const Color(0xFFF3F4F6),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: isActive ? Colors.white : const Color(0xFF9CA3AF), size: 16),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 9,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF9CA3AF),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressDivider(bool isActive) {
    return Container(
      margin: const EdgeInsets.only(left: 4, right: 4, bottom: 16), // offset for text below
      height: 1,
      color: isActive ? const Color(0xFF7E22CE) : const Color(0xFFD1D5DB),
      // Using dashed style approximation by a simple thin line
    );
  }

  Widget _buildActionButtonsRow(String primaryActionText) {
    // Replaced "View Details" with Call and Message as per user request
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF4C1D95)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Icon(Icons.call_outlined, color: Color(0xFF4C1D95), size: 20),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF4C1D95)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Icon(Icons.message_outlined, color: Color(0xFF4C1D95), size: 20),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: ElevatedButton(
            onPressed: () {
              if (primaryActionText == languageProvider.customerStrings.trackLive) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BookingTrackingScreen()),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1C003D), // Deep Purple
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                primaryActionText,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
