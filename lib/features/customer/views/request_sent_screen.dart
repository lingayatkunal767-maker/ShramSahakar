import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';

import 'confirm_visit_screen.dart';

class RequestSentScreen extends StatefulWidget {
  const RequestSentScreen({super.key});

  @override
  State<RequestSentScreen> createState() => _RequestSentScreenState();
}

class _RequestSentScreenState extends State<RequestSentScreen> {
  bool _notifyMe = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 24),
            _buildWorkerCard(),
            const SizedBox(height: 16),
            _buildProgressTracker(),
            const SizedBox(height: 16),
            _buildRequestSummary(),
            const SizedBox(height: 16),
            _buildChargesCard(),
            const SizedBox(height: 16),
            _buildNotificationToggle(),
            const SizedBox(height: 24),
            _buildFooter(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Text(languageProvider.customerStrings.requestSent,
        style: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF3B0764),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle_outlined, color: Color(0xFF4B2183), size: 28),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: const Color(0xFFE5E7EB),
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: Color(0xFFDCFCE7),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 40),
          ),
        ),
        const SizedBox(height: 16),
        Text(languageProvider.customerStrings.requestSentSuccessfully,
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
        ),
        const SizedBox(height: 8),
        Text(
          'Your service request has been sent to Ramesh Patil.',
          style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey[200],
            child: const Icon(Icons.person, color: Colors.grey, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Ramesh Patil (Plumber)',
                        style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFF16A34A), size: 14),
                        const SizedBox(width: 4),
                        Text('4.8', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Shivshakti Kamgar Seva Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDBEAFE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(languageProvider.customerStrings.waitingForWorkerResponse, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF1E3A8A))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressTracker() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _buildTimelineStep(1, '1. Request Sent', true, isCurrent: false),
          _buildTimelineLine(isActive: true),
          _buildTimelineStep(2, '2. Waiting for Worker', false, isCurrent: true),
          _buildTimelineLine(isActive: false),
          _buildTimelineStep(3, '3. Worker Accepted', false, isCurrent: false),
          _buildTimelineLine(isActive: false),
          _buildTimelineStep(4, '4. Visit Confirmed', false, isCurrent: false),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(int step, String title, bool isCompleted, {bool isCurrent = false}) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: isCompleted
              ? const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 24)
              : isCurrent
                  ? const Icon(Icons.access_time_filled, color: Color(0xFF1E3A8A), size: 24)
                  : Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3F4F6),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          step.toString(),
                          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF9CA3AF)),
                        ),
                      ),
                    ),
        ),
        const SizedBox(width: 16),
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: (isCompleted || isCurrent) ? FontWeight.w700 : FontWeight.w500,
            color: (isCompleted || isCurrent) ? const Color(0xFF111827) : const Color(0xFF9CA3AF),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineLine({required bool isActive}) {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 11, top: 4, bottom: 4),
          width: 2,
          height: 24,
          color: isActive ? const Color(0xFF1E3A8A) : const Color(0xFFE5E7EB),
        ),
      ],
    );
  }

  Widget _buildRequestSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.yourRequestSummaryCaps, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF374151))),
          const SizedBox(height: 16),
          _buildSummaryRow('Service', 'Plumbing', isBold: true),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 80,
                child: Text(languageProvider.customerStrings.problem, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
              ),
              Expanded(
                child: Text(
                  '"Kitchen sink is leaking."',
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827), height: 1.4),
                ),
              ),
              const SizedBox(width: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.grey[200],
                  child: const Icon(Icons.plumbing, color: Colors.grey),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSummaryRow('Time', 'Today, 6:00 PM'),
          const SizedBox(height: 16),
          _buildSummaryRow('Location', 'Ahmednagar, Maharashtra'),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
              color: const Color(0xFF111827),
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }

  Widget _buildChargesCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.visitingInspectionCharge, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
              Text('₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.info_outline, size: 14, color: Color(0xFF6B7280)),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(languageProvider.customerStrings.notPaidYet, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF4B5563))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'You will be asked to pay ₹100 only if the worker accepts your request.',
            style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(languageProvider.customerStrings.notifyMeWhenWorkerResponds, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
          ),
          Switch(
            value: _notifyMe,
            onChanged: (val) {
              setState(() {
                _notifyMe = val;
              });
            },
            activeThumbColor: Colors.white,
            activeTrackColor: const Color(0xFF1E3A8A),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Text(
          'Waiting for Ramesh to respond... Once the worker accepts, you\'ll be notified to confirm the visit.',
          style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.4),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: 220,
          child: OutlinedButton(
            onPressed: () {
              // Handle Cancel
              Navigator.pop(context); // Pop RequestSentScreen
              Navigator.pop(context); // Pop WorkerProfileScreen
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFDC2626), // Red text
              side: const BorderSide(color: Color(0xFFDC2626)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(languageProvider.customerStrings.cancelRequest, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 32),
        TextButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ConfirmVisitScreen()),
            );
          },
          icon: const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF16A34A)),
          label: Text(languageProvider.customerStrings.simulateWorkerAccepted,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF16A34A),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
