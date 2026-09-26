import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'rate_review_screen.dart';
import 'booking_tracking_screen.dart';
import 'customer_main_screen.dart' as customer_home;

class PaymentSuccessScreen extends StatelessWidget {
  CustomerStrings get c => languageProvider.customerStrings;

  final String workerName;
  final String? service;
  final String paymentMethod;
  final bool isFinalPayment;

  const PaymentSuccessScreen({
    super.key,
    this.workerName = 'Ramesh Patil',
    this.service,
    this.paymentMethod = 'UPI',
    this.isFinalPayment = false,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final timeStr = DateFormat('hh:mm a').format(now);
    final txnId = 'SVS-2026-${now.millisecondsSinceEpoch.toString().substring(7)}';

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 24),
            _buildServiceDetailsCard(timeStr),
            const SizedBox(height: 16),
            _buildPaymentBreakdownCard(),
            const SizedBox(height: 16),
            _buildTransactionCard(txnId),
            const SizedBox(height: 16),
            _buildSuccessNote(),
            const SizedBox(height: 24),
            _buildNextSteps(),
            const SizedBox(height: 24),
            _buildActionButtons(context),
            const SizedBox(height: 12),
            Text('Invoice will be available after review.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF)), textAlign: TextAlign.center),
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
      leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)), onPressed: () => Navigator.pop(context)),
      title: Text('Payment Success', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildSuccessHeader() {
    return Column(children: [
      Container(
        width: 72, height: 72,
        decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
        child: const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 36),
      ),
      const SizedBox(height: 12),
      Text('Payment Successful!', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
          const SizedBox(width: 6),
          Text('PAID', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
        ]),
      ),
    ]);
  }

  Widget _buildServiceDetailsCard(String timeStr) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: const BoxDecoration(
              color: Color(0xFFF3F4F6),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(11), topRight: Radius.circular(11)),
            ),
            child: Row(children: [
              Text('SERVICE DETAILS', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563), letterSpacing: 0.5)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              _detailRow(c.service, service ?? languageProvider.customerStrings.kitchenSinkRepair, bold: true),
              const SizedBox(height: 8),
              _detailRow('Worker', workerName, bold: true),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(c.status, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
                Row(children: [
                  const Icon(Icons.check, color: Color(0xFF16A34A), size: 14),
                  const SizedBox(width: 4),
                  Text('Paid', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
                ]),
              ]),
              const SizedBox(height: 8),
              _detailRow('Date/Time', 'Today, $timeStr'),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool bold = false}) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: bold ? FontWeight.w700 : FontWeight.w500, color: const Color(0xFF111827))),
    ]);
  }

  Widget _buildPaymentBreakdownCard() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: const BoxDecoration(color: Color(0xFFF3F4F6), borderRadius: BorderRadius.only(topLeft: Radius.circular(11), topRight: Radius.circular(11))),
            child: Row(children: [Text('PAYMENT BREAKDOWN', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563), letterSpacing: 0.5))]),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              if (!isFinalPayment) ...[
                _paidRow('Visiting Charge', '₹100'),
                const Divider(height: 20, color: Color(0xFFE5E7EB)),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Total Paid', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  Text('₹100', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF16A34A))),
                ]),
              ] else ...[
                _paidRow(c.inspectionCharge, '₹100'),
                const SizedBox(height: 8),
                _paidRow(c.finalServiceAmount, '₹550'),
                const Divider(height: 20, color: Color(0xFFE5E7EB)),
                _detailRow(c.totalProjectCost, '₹650'),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Total Paid', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  Text('₹650', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF16A34A))),
                ]),
              ],
            ]),
          ),
        ],
      ),
    );
  }

  Widget _paidRow(String label, String amount) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
      Row(children: [
        Text(amount, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(4)),
          child: Text('PAID', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
        ),
      ]),
    ]);
  }

  Widget _buildTransactionCard(String txnId) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            const Icon(Icons.receipt_outlined, size: 16, color: Color(0xFF4B5563)),
            const SizedBox(width: 6),
            Text('Method: $paymentMethod', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), fontWeight: FontWeight.w500)),
          ]),
          Row(children: [
            const Icon(Icons.lock, size: 14, color: Color(0xFF16A34A)),
            const SizedBox(width: 4),
            Text('Secure Payment', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF16A34A), fontWeight: FontWeight.w600)),
          ]),
        ]),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Txn ID: $txnId', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
            child: Text('Successful', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
          ),
        ]),
      ]),
    );
  }

  Widget _buildSuccessNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFF86EFAC))),
      child: Row(children: [
        const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 18),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(isFinalPayment ? 'Service Completed & Bill Paid' : 'Visiting Charge Paid', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
          Text(isFinalPayment ? 'Your payment has been recorded successfully. No dues remain.' : 'Your visiting charge of ₹100 has been received successfully.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF166534), height: 1.3)),
        ])),
      ]),
    );
  }

  Widget _buildNextSteps() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Text('NEXT STEPS', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563), letterSpacing: 0.5)),
          const SizedBox(height: 16),
          if (isFinalPayment)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stepItem(Icons.check_circle, 'Pay', true, false),
                _stepLine(true),
                _stepItem(Icons.star_border, c.review, false, true),
                _stepLine(false),
                _stepItem(Icons.receipt_outlined, c.invoice, false, false),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stepItem(Icons.check_circle, 'Pay', true, false),
                _stepLine(true),
                _stepItem(Icons.location_on, 'Track', false, true),
                _stepLine(false),
                _stepItem(Icons.handyman, 'Service', false, false),
              ],
            ),
        ],
      ),
    );
  }

  Widget _stepItem(IconData icon, String label, bool done, bool current) {
    return Column(children: [
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: done ? const Color(0xFF16A34A) : current ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
          shape: BoxShape.circle,
          border: current ? Border.all(color: const Color(0xFF4B2183), width: 2) : null,
        ),
        child: Icon(icon, color: (done || current) ? Colors.white : const Color(0xFF9CA3AF), size: 18),
      ),
      const SizedBox(height: 4),
      Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: current ? FontWeight.w700 : FontWeight.w400, color: current ? const Color(0xFF4B2183) : const Color(0xFF6B7280))),
    ]);
  }

  Widget _stepLine(bool done) {
    return Container(height: 2, width: 40, color: done ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB));
  }

  Widget _buildActionButtons(BuildContext context) {
    if (isFinalPayment) {
      return Column(children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RateReviewScreen(workerName: workerName, service: service ?? languageProvider.customerStrings.kitchenSinkRepair))),
            icon: const Icon(Icons.star_border, size: 18),
            label: Text('Rate & Review Worker', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B2183),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const customer_home.CustomerMainScreen(initialIndex: 0)),
                (route) => false,
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFD1D5DB)),
              foregroundColor: const Color(0xFF374151),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Back to Home', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
      ]);
    } else {
      return Column(children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BookingTrackingScreen())),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B2183),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Proceed to Booking Tracking', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const customer_home.CustomerMainScreen(initialIndex: 0)),
                (route) => false,
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFD1D5DB)),
              foregroundColor: const Color(0xFF374151),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Back to Home', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
      ]);
    }
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, c.home, false),
            _navItem(Icons.work_outline, c.services, false),
            ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: 'payment_success'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('payment_success'),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isActive ? Colors.green : const Color(0xFF4B2183), 
                  shape: BoxShape.circle
                ),
                child: Icon(isActive ? Icons.record_voice_over : Icons.voice_over_off, color: Colors.white, size: 24),
              ),
            ),
          ],
        );
      },
    ),
            _navItem(Icons.location_on, c.tracking, true),
            _navItem(Icons.person_outline, c.profile, false),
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
