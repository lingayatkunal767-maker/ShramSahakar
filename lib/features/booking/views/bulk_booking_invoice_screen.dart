import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import '../../customer/views/customer_main_screen.dart';

class BulkBookingInvoiceScreen extends StatelessWidget {
  const BulkBookingInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {

    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = CustomerStrings.of(languageProvider.lang);
        final now = DateTime.now();
    final invNum = 'INV-${DateFormat('yyyy-MM').format(now)}-${now.day.toString().padLeft(2, '0')}45';
    final txnId = 'SVS-2026-TXN${now.millisecondsSinceEpoch.toString().substring(6)}';

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context, s),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            _buildTopBanner(s),
            const SizedBox(height: 16),
            _buildInvoiceCard(invNum, txnId, s),
            const SizedBox(height: 24),
            _buildActionButtons(context, s),
            const SizedBox(height: 32),
          ],
        ),
      ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, CustomerStrings s) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF1C003D)), 
        onPressed: () => Navigator.pop(context)
      ),
      title: Text(s.invoiceTitle, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF1C003D))),
    );
  }

  Widget _buildTopBanner(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7), 
        borderRadius: BorderRadius.circular(10), 
        border: Border.all(color: const Color(0xFF86EFAC))
      ),
      child: Row(children: [
        const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 20),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.invoiceGenerated, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
          Text(s.advancePaymentInvoiceReady, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF166534))),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: const Color(0xFF16A34A), borderRadius: BorderRadius.circular(6)),
          child: Text(s.paid, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
        ),
      ]),
    );
  }

  Widget _buildInvoiceCard(String invNum, String txnId, CustomerStrings s) {
    final now = DateTime.now();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          // Purple header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFF1C003D),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(s.bulkBookingAdvanceInvoice, style: GoogleFonts.inter(fontSize: 10, color: Colors.white70, letterSpacing: 0.5)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFF16A34A), borderRadius: BorderRadius.circular(6)),
                    child: Text(s.paidWithCheck, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                ]),
                const SizedBox(height: 8),
                Text(invNum, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Text('Date: ${DateFormat('dd MMM yyyy').format(now)}', style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionLabel(s.parties),
                const SizedBox(height: 8),
                _partyRow(s.customerLabel, 'Aakanksha'),
                _partyRow(s.societyLabel, s.sevaShramSociety),
                const Divider(height: 24, color: Color(0xFFE5E7EB)),

                _sectionLabel(s.serviceSummary),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.bulkBookingHouseholdWork, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                    Text(s.threeServices18Workers, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.4)),
                  ])),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(6)),
                    child: Text(s.advancePaid, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFFB45309))),
                  ),
                ]),
                const Divider(height: 24, color: Color(0xFFE5E7EB)),

                _sectionLabel(s.estimationBreakdown),
                const SizedBox(height: 8),
                _billRow(s.totalLabourCost, s.rupee36000),
                _billRow(s.totalMaterialCost, s.rupee12000),
                _billRow(s.cooperativeSocietyTax10, s.rupee4800),
                _billRow(s.visitingChargeAdjusted, s.rupee200),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(s.totalEstimationCaps, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF374151), letterSpacing: 0.3)),
                    Text(s.rupee53000, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w800, color: const Color(0xFF111827))),
                  ]),
                ),
                const Divider(height: 24, color: Color(0xFFE5E7EB)),

                _sectionLabel(s.paymentSummaryCaps),
                const SizedBox(height: 8),
                _paidRow(s.advancePayment25, '₹13,250'),
                const Divider(height: 14, color: Color(0xFFE5E7EB)),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(s.totalPaidNow, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  Text('₹13,250', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF16A34A))),
                ]),
                const Divider(height: 24, color: Color(0xFFE5E7EB)),

                _sectionLabel(s.transactionDetailsCaps),
                const SizedBox(height: 8),
                _detailRow2(s.transactionId, txnId),
                _detailRow2(s.paymentMethod, s.upi),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
                    const SizedBox(width: 6),
                    Text(s.successful, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF9CA3AF), letterSpacing: 0.5));
  }

  Widget _partyRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 80, child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)))),
        Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
      ]),
    );
  }

  Widget _billRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)))),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
      ]),
    );
  }

  Widget _paidRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)))),
        Row(children: [
          const Icon(Icons.check, color: Color(0xFF16A34A), size: 13),
          const SizedBox(width: 4),
          Text('$value PAID', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
        ]),
      ]),
    );
  }

  Widget _detailRow2(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: const Color(0xFF111827))),
      ]),
    );
  }

  Widget _buildActionButtons(BuildContext context, CustomerStrings s) {
    return Column(children: [
      SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.downloadingInvoice))),
          icon: const Icon(Icons.download_outlined, size: 18),
          label: Text(s.downloadInvoice, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1C003D),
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
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.sharingInvoice))),
          icon: const Icon(Icons.share_outlined, size: 18),
          label: Text(s.shareInvoice, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF374151),
            side: const BorderSide(color: Color(0xFFD1D5DB)),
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
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const CustomerMainScreen()),
              (route) => false,
            );
          },
          icon: const Icon(Icons.home_outlined, size: 18),
          label: Text(s.backToHome, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF1C003D),
            side: const BorderSide(color: Color(0xFF1C003D)),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
    ]);
  }
}
