import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';

import 'manual_confirm_visit_screen.dart';

class ManualRequestSentScreen extends StatefulWidget {
  final Map<String, dynamic> worker;
  final String scheduledDate;
  final String scheduledTime;
  final String problem;

  const ManualRequestSentScreen({
    super.key,
    required this.worker,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.problem,
  });

  @override
  State<ManualRequestSentScreen> createState() => _ManualRequestSentScreenState();
}

class _ManualRequestSentScreenState extends State<ManualRequestSentScreen> {
  bool _notifyMe = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildSuccessHeader(),
            const SizedBox(height: 24),
            _buildWorkerCard(),
            const SizedBox(height: 16),
            _buildTimelineCard(),
            const SizedBox(height: 16),
            _buildRequestSummaryCard(),
            const SizedBox(height: 16),
            _buildChargeCard(),
            const SizedBox(height: 16),
            _buildNotifyToggle(),
            const SizedBox(height: 20),
            Text(
              'Waiting for ${widget.worker['name'].split(' ')[0]} to respond... Once the worker accepts, you\'ll be notified to confirm the visit.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.4),
            ),
            const SizedBox(height: 24),
            _buildCancelButton(),
            const SizedBox(height: 40),
            _buildDevSimulateButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            color: Color(0xFF86EFAC), // Light green
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle, color: Color(0xFF166534), size: 32),
        ),
        const SizedBox(height: 16),
        Text(languageProvider.customerStrings.requestSentSuccessfully,
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
        ),
        const SizedBox(height: 8),
        Text(
          'Your service request has been sent to ${widget.worker['name']}.',
          style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)),
        ),
      ],
    );
  }

  Widget _buildWorkerCard() {
    final hasImage = widget.worker['image'] != null;
    final avatarColor = widget.worker['color'] as Color? ?? const Color(0xFF4B2183);
    final initials = widget.worker['initials'] as String? ?? (widget.worker['name'] as String? ?? 'W').substring(0, 1);
    final subtitle = widget.worker['category'] as String?
        ?? widget.worker['distance'] as String?
        ?? 'Professional Worker';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: avatarColor,
            backgroundImage: hasImage ? NetworkImage(widget.worker['image'] as String) : null,
            child: hasImage ? null : Text(initials, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.worker['name'] as String? ?? 'Worker',
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827)),
                      ),
                    ),
                    const Icon(Icons.star, color: Color(0xFF16A34A), size: 14),
                    const SizedBox(width: 2),
                    Text('${widget.worker['rating'] ?? '4.8'}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(12)),
                  child: Text(languageProvider.customerStrings.waitingForWorkerResponse, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF1E3A8A))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _timelineStep(1, '1. Request Sent', isCompleted: true),
          _timelineStep(2, '2. Waiting for Worker', isActive: true),
          _timelineStep(3, '3. Worker Accepted', isPending: true),
          _timelineStep(4, '4. Visit Confirmed', isPending: true, isLast: true),
        ],
      ),
    );
  }

  Widget _timelineStep(int step, String label, {bool isCompleted = false, bool isActive = false, bool isPending = false, bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            if (isCompleted)
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 20)
            else if (isActive)
              const Icon(Icons.schedule, color: Color(0xFF0F172A), size: 20)
            else
              Container(
                width: 20, height: 20,
                decoration: const BoxDecoration(color: Color(0xFFF3F4F6), shape: BoxShape.circle),
                child: Center(child: Text('$step', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF), fontWeight: FontWeight.w600))),
              ),
            if (!isLast)
              Container(width: 1, height: 20, color: isCompleted || isActive ? const Color(0xFFE5E7EB) : const Color(0xFFF3F4F6)),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 16),
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w700 : (isCompleted ? FontWeight.w600 : FontWeight.w500),
                color: isPending ? const Color(0xFF9CA3AF) : const Color(0xFF111827),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRequestSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.yourRequestSummaryCaps, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: const Color(0xFF374151))),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Text(languageProvider.customerStrings.service, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
              ),
              Expanded(
                flex: 5,
                child: Text(languageProvider.customerStrings.plumbing, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Text(languageProvider.customerStrings.problem, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
              ),
              Expanded(
                flex: 3,
                child: Text(widget.problem, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827), height: 1.4)),
              ),
              Expanded(
                flex: 2,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    'assets/images/plumbing_issue.jpg',
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 40, color: Colors.grey[300],
                      child: const Icon(Icons.image, color: Colors.grey, size: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Text(languageProvider.customerStrings.time, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
              ),
              Expanded(
                flex: 5,
                child: Text('${widget.scheduledDate}, ${widget.scheduledTime}', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF111827))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Text(languageProvider.customerStrings.location, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
              ),
              Expanded(
                flex: 5,
                child: Text(languageProvider.customerStrings.ahmednagarMaharashtra, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF111827))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChargeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.visitingInspectionCharge, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
              Text('₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.info_outline, color: Color(0xFF6B7280), size: 14),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)),
                child: Text(languageProvider.customerStrings.notPaidYet, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF4B5563))),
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

  Widget _buildNotifyToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(languageProvider.customerStrings.notifyMeWhenWorkerResponds,
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF111827)),
            ),
          ),
          Switch(
            value: _notifyMe,
            onChanged: (val) => setState(() => _notifyMe = val),
            activeThumbColor: Colors.white,
            activeTrackColor: const Color(0xFF0F172A),
          ),
        ],
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: 200,
      height: 40,
      child: OutlinedButton(
        onPressed: () {
          // Cancel flow
          Navigator.pop(context);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFDC2626),
          side: const BorderSide(color: Color(0xFFDC2626)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(languageProvider.customerStrings.cancelRequest, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildDevSimulateButton(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        // Go to Customer's next step: Confirm Visit
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ManualConfirmVisitScreen(
              worker: widget.worker,
              scheduledDate: widget.scheduledDate,
              scheduledTime: widget.scheduledTime,
            ),
          ),
        );
      },
      icon: const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF16A34A)),
      label: Text(languageProvider.customerStrings.simulateWorkerAccepted, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF16A34A), fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
    );
  }
}
