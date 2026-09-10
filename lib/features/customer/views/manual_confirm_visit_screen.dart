import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_tracking_screen.dart';

// Or redirect to home after payment

class ManualConfirmVisitScreen extends StatefulWidget {
  final Map<String, dynamic> worker;
  final String scheduledDate;
  final String scheduledTime;

  const ManualConfirmVisitScreen({
    super.key,
    required this.worker,
    required this.scheduledDate,
    required this.scheduledTime,
  });

  @override
  State<ManualConfirmVisitScreen> createState() => _ManualConfirmVisitScreenState();
}

class _ManualConfirmVisitScreenState extends State<ManualConfirmVisitScreen> {
  String _selectedPayment = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildSuccessHeader(),
            const SizedBox(height: 24),
            _buildWorkerCard(),
            const SizedBox(height: 16),
            _buildRequestSummaryCard(),
            const SizedBox(height: 24),
            _buildChargeHeader(),
            const SizedBox(height: 16),
            _buildInfoBox(),
            const SizedBox(height: 24),
            _buildBillSummaryCard(),
            const SizedBox(height: 24),
            Text('Payment Method', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
            const SizedBox(height: 12),
            _buildPaymentOptions(),
            const SizedBox(height: 40),
            _buildPayButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFF86EFAC),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle, color: Color(0xFF166534), size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            'Worker Accepted Your\nRequest!',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: const Color(0xFF111827), height: 1.2),
          ),
          const SizedBox(height: 8),
          Text(
            '${widget.worker['name']} is ready to visit you.',
            style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF4B5563)),
          ),
        ],
      ),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: avatarColor,
            backgroundImage: hasImage ? NetworkImage(widget.worker['image'] as String) : null,
            child: hasImage ? null : Text(initials, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.worker['name'] as String? ?? 'Worker', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFF59E0B), size: 12),
                          const SizedBox(width: 4),
                          Text('${widget.worker['rating'] ?? '4.8'}', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.work_outline, size: 12, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Text('${widget.worker['jobs'] ?? '100+'} jobs', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                    const SizedBox(width: 8),
                    const Text('•', style: TextStyle(color: Color(0xFF9CA3AF))),
                    const SizedBox(width: 8),
                    const Icon(Icons.location_on_outlined, size: 12, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Text(widget.worker['distance'] as String? ?? 'Nearby', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'assets/images/plumbing_issue.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 60, height: 60, color: Colors.grey[200],
                child: const Icon(Icons.image, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.worker['category'] as String? ?? 'Service', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF8B5CF6))),
                const SizedBox(height: 2),
                Text('Kitchen sink is leaking', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 12, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Text('${widget.scheduledDate}, ${widget.scheduledTime}', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 12, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Text('Ahmednagar, Maharashtra', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChargeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Visiting / Inspection Charge', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF4B5563))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(4)),
              child: Text('DUE', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFFDC2626))),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text('₹100', style: GoogleFonts.inter(fontSize: 42, fontWeight: FontWeight.w800, color: const Color(0xFF2E1065))),
      ],
    );
  }

  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info, color: Color(0xFF6D28D9), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Why am I paying ₹100?', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF6D28D9))),
                const SizedBox(height: 4),
                Text(
                  'The ₹100 is only for the worker\'s visit and inspection. It is NOT the final service cost. After inspection, the worker will provide a separate estimate for labour and materials.',
                  style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4C1D95), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillSummaryCard() {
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
              Text('Visiting / Inspection', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
              Text('₹100', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Service Charge', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
              Text('Not estimated yet', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Due Now', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
              Text('₹100', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF111827))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOptions() {
    return Column(
      children: [
        _buildPaymentOption(
          id: 'UPI',
          title: 'UPI',
          icon: Icons.qr_code_scanner, // Simulated icon for UPI
          trailingImage: 'assets/images/upi_logo.png', // Assuming we have this, or just text
        ),
        const SizedBox(height: 12),
        _buildPaymentOption(
          id: 'Card',
          title: 'Credit / Debit Card',
          icon: Icons.credit_card,
        ),
      ],
    );
  }

  Widget _buildPaymentOption({required String id, required String title, required IconData icon, String? trailingImage}) {
    final isSelected = _selectedPayment == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF3F0FF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? const Color(0xFF6D28D9) : const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? const Color(0xFF6D28D9) : const Color(0xFF9CA3AF),
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500, color: const Color(0xFF111827))),
            const Spacer(),
            if (id == 'Card')
              const Icon(Icons.payment, color: Color(0xFF4B5563), size: 24)
            else if (id == 'UPI')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: Colors.white,
                child: Text('UPI', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFFF58220))),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPayButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // Add your payment success navigation logic here.
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const BookingTrackingScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B0764),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text('Pay ₹100', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
