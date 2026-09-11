import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class InvoiceScreen extends StatelessWidget {
  CustomerStrings get c => languageProvider.customerStrings;

  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final invoiceNo = 'INV-${DateFormat('yyyyMMdd').format(now)}-0042';
    final dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(now);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 24),
            _buildInvoiceCard(invoiceNo, dateStr),
            const SizedBox(height: 16),
            _buildRatingCard(context),
            const SizedBox(height: 16),
            _buildActionButtons(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)), onPressed: () => Navigator.pop(context)),
      title: Text('Invoice', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.share_outlined, color: Color(0xFF4B2183)), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(c.sharingInvoice)))),
        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildSuccessHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 70, height: 70,
            decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
            child: const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 36),
          ),
          const SizedBox(height: 12),
          Text('Payment Successful!', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 4),
          Text('Your invoice has been generated and saved.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
        ],
      ),
    );
  }

  Widget _buildInvoiceCard(String invoiceNo, String dateStr) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('INVOICE', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183), letterSpacing: 1)),
                Text(invoiceNo, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
              ]),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
                child: Text('PAID', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Date: $dateStr', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
          const Divider(height: 28, color: Color(0xFFE5E7EB)),

          // Customer & Worker
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('CUSTOMER', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF9CA3AF), letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Text('Ramesh Patil (Customer)', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                  Text('Ahmednagar, MH', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                ]),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('WORKER', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF9CA3AF), letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827)), textAlign: TextAlign.end),
                  Text('Plumber · Shivshakti Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)), textAlign: TextAlign.end),
                ]),
              ),
            ],
          ),
          const Divider(height: 28, color: Color(0xFFE5E7EB)),

          // Service
          Text('SERVICE DETAILS', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF9CA3AF), letterSpacing: 0.5)),
          const SizedBox(height: 12),
          _invoiceDetailRow('Service:', 'Plumbing'),
          _invoiceDetailRow('Problem:', 'Kitchen sink leaking'),
          _invoiceDetailRow('Location:', 'Ahmednagar, Maharashtra'),
          _invoiceDetailRow('Booking ID:', '#SRV-9082'),
          const Divider(height: 28, color: Color(0xFFE5E7EB)),

          // Charges
          Text('CHARGES', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF9CA3AF), letterSpacing: 0.5)),
          const SizedBox(height: 12),
          _chargeRow('Visiting / Inspection', '₹100', paid: true),
          const SizedBox(height: 8),
          _chargeRow('Labour Charges', '₹300'),
          const SizedBox(height: 8),
          _chargeRow('Material Charges', '₹250'),
          const SizedBox(height: 8),
          _chargeRow('Additional Charges', '₹0'),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL AMOUNT PAID', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
              Text('₹650', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF5F3FF), borderRadius: BorderRadius.circular(8)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Text('Payment Breakdown', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
              const SizedBox(height: 4),
              Text('Visiting (Paid earlier): ₹100  +  Service (Paid now): ₹550  =  ₹650', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B2183)), textAlign: TextAlign.center),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _invoiceDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 90, child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)))),
          Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
        ],
      ),
    );
  }

  Widget _chargeRow(String label, String value, {bool paid = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
        Row(children: [
          if (paid) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(4)),
              child: Text('PAID', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
            ),
          ],
          Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
        ]),
      ],
    );
  }

  Widget _buildRatingCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Text('Rate Your Experience', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 6),
          Text('How was Ramesh Patil\'s service?', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
          const SizedBox(height: 12),
          _RatingStars(),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(c.invoiceDownloaded))),
            icon: const Icon(Icons.download_outlined, size: 18),
            label: Text('Download Invoice', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B2183),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // Navigate back all the way to home
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            icon: const Icon(Icons.home_outlined, size: 18),
            label: Text('Back to Home', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF4B2183),
              side: const BorderSide(color: Color(0xFF4B2183)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, 'Home', false),
            _navItem(Icons.calendar_today_outlined, 'Bookings', true),
            Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle), child: const Icon(Icons.assistant, color: Colors.white, size: 24)),
            _navItem(Icons.location_on_outlined, 'Tracking', false),
            _navItem(Icons.person_outline, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), size: 22),
      const SizedBox(height: 4),
      Text(label, style: GoogleFonts.inter(fontSize: 10, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
    ]);
  }
}

class _RatingStars extends StatefulWidget {
  @override
  State<_RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<_RatingStars> {
  CustomerStrings get c => languageProvider.customerStrings;

  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (i) => GestureDetector(
            onTap: () => setState(() => _rating = i + 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Icon(
                i < _rating ? Icons.star : Icons.star_border,
                size: 36,
                color: i < _rating ? const Color(0xFFF59E0B) : const Color(0xFFD1D5DB),
              ),
            ),
          )),
        ),
        if (_rating > 0) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: 180,
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Rating submitted: $_rating stars. Thank you!'))),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Submit Rating', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ],
    );
  }
}
