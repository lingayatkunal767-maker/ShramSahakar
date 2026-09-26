import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../l10n/language_provider.dart';
import 'bulk_booking_success_screen.dart';

class BulkBookingReviewScreen extends StatefulWidget {
  final String societyName;
  final String category;
  final int workerCount;
  final DateTime startDate;
  final TimeOfDay startTime;
  final String duration;
  final String location;
  final String notes;

  const BulkBookingReviewScreen({
    super.key,
    required this.societyName,
    required this.category,
    required this.workerCount,
    required this.startDate,
    required this.startTime,
    required this.duration,
    required this.location,
    required this.notes,
  });

  @override
  State<BulkBookingReviewScreen> createState() =>
      _BulkBookingReviewScreenState();
}

class _BulkBookingReviewScreenState extends State<BulkBookingReviewScreen> {
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = languageProvider.customerStrings;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              s.reviewYourRequest.replaceAll('\n', ' '),
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 16.0,
              bottom: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSocietyCard(s),
                const SizedBox(height: 24),
                Text(
                  s.bookingDetails,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 16),
                _buildDetailsContainer(s, context),
                const SizedBox(height: 24),
                _buildTermsCheckbox(s),
                const SizedBox(height: 32),
                _buildSubmitButton(s),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocietyCard(s) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD8B4FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.business, color: Color(0xFF7E22CE), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  s.cooperativeSociety,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF7E22CE),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            s.getSocietyName(widget.societyName),
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsContainer(s, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _buildDetailRow(s.servicesRequested, widget.category.split(', ').map((e) => s.getServiceName(e)).join(', ')),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _buildDetailRow(s.totalWorkersLabel, s.workersCount(widget.workerCount.toString())),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _buildDetailRow(
            s.preferredDate,
            '${DateFormat('MMM d, y').format(widget.startDate)} at ${widget.startTime.format(context)}',
          ),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _buildDetailRow(s.workLocation, widget.location),
          if (widget.notes.isNotEmpty) ...[
            const Divider(height: 24, color: Color(0xFFE5E7EB)),
            _buildDetailRow(s.additionalInstructionsTitle, widget.notes),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF111827),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox(s) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: _agreedToTerms,
            onChanged: (value) {
              setState(() {
                _agreedToTerms = value ?? false;
              });
            },
            activeColor: const Color(0xFF1C003D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            s.bySubmittingYouAgree,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF4B5563),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(s) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _agreedToTerms
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BulkBookingSuccessScreen(),
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1C003D),
              disabledBackgroundColor: const Color(0xFFE5E7EB),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  s.submitRequest,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _agreedToTerms ? Colors.white : const Color(0xFF9CA3AF),
                  ),
                ),
                if (_agreedToTerms) ...[
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
