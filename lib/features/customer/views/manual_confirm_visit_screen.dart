import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_tracking_screen.dart';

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
  final _upiController = TextEditingController();
  bool _agreed = false;

  final _paymentMethods = [
    {'id': 'UPI', 'icon': Icons.account_balance_wallet_outlined, 'label': 'UPI'},
    {'id': 'Debit/Credit Card', 'icon': Icons.credit_card_outlined, 'label': 'Debit/Credit Card'},
    {'id': 'Net Banking', 'icon': Icons.account_balance_outlined, 'label': 'Net Banking'},
    {'id': 'Wallet', 'icon': Icons.wallet_outlined, 'label': 'Wallet'},
  ];

  @override
  void dispose() {
    _upiController.dispose();
    super.dispose();
  }

  Map<String, dynamic> get w => widget.worker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)), onPressed: () => Navigator.pop(context)),
        title: Text('Confirm Visit', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoBanner(),
                  const SizedBox(height: 16),
                  _buildWorkerCard(),
                  const SizedBox(height: 16),
                  _buildSummaryCard(),
                  const SizedBox(height: 20),
                  Text('Choose Payment Method', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  const SizedBox(height: 12),
                  ..._paymentMethods.map(_buildPaymentOption),
                  const SizedBox(height: 8),
                  _buildSecureNote(),
                  const SizedBox(height: 12),
                  _buildAgreementCheckbox(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFDBEAFE))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Icon(Icons.info_outline, color: Color(0xFF1E3A8A), size: 16),
        const SizedBox(width: 8),
        Expanded(child: Text('Pay the ₹${w['visitCharge']} visiting charge to confirm your booking. The worker will then travel to your location.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A), height: 1.4))),
      ]),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: (w['color'] as Color).withOpacity(0.15),
          child: Text(w['initials'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: w['color'] as Color)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(w['name'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
          Text('${w['category']} · ${w['society']}', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563)), overflow: TextOverflow.ellipsis),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: (w['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Text('₹${w['visitCharge']} Visit', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: w['color'] as Color)),
        ),
      ]),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF4B2183), borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Visiting Charge', style: GoogleFonts.inter(fontSize: 13, color: Colors.white70)),
            Text('₹${w['visitCharge']}', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Scheduled', style: GoogleFonts.inter(fontSize: 12, color: Colors.white60)),
            Text('${widget.scheduledDate} · ${widget.scheduledTime}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
          ]),
          const Divider(height: 16, color: Colors.white24),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.info_outline, color: Colors.white54, size: 12),
            const SizedBox(width: 6),
            Expanded(child: Text('Estimated service charge ₹${w['serviceCharge']} will be finalized after worker inspection.', style: GoogleFonts.inter(fontSize: 11, color: Colors.white54))),
          ]),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(Map<String, dynamic> method) {
    final isSelected = _selectedPayment == method['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = method['id'] as String),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF5F3FF) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB), width: isSelected ? 1.5 : 1),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Icon(method['icon'] as IconData, size: 22, color: isSelected ? const Color(0xFF4B2183) : const Color(0xFF4B5563)),
                const SizedBox(width: 12),
                Expanded(child: Text(method['label'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
                Radio<String>(
                  value: method['id'] as String,
                  groupValue: _selectedPayment,
                  onChanged: (v) => setState(() => _selectedPayment = v!),
                  activeColor: const Color(0xFF4B2183),
                ),
              ]),
            ),
            if (isSelected && method['id'] == 'UPI')
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: TextField(
                  controller: _upiController,
                  style: GoogleFonts.inter(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Enter UPI ID (e.g., 9876543210@ybl)',
                    hintStyle: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecureNote() {
    return Row(children: [
      const Icon(Icons.lock_outline, size: 14, color: Color(0xFF16A34A)),
      const SizedBox(width: 6),
      Text('Secure Payment · Your payment information is protected.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
    ]);
  }

  Widget _buildAgreementCheckbox() {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Checkbox(
        value: _agreed,
        onChanged: (v) => setState(() => _agreed = v ?? false),
        activeColor: const Color(0xFF4B2183),
      ),
      Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _agreed = !_agreed),
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Text('I agree to pay ₹${w['visitCharge']} visiting charge to confirm my booking.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), height: 1.4)),
          ),
        ),
      ),
    ]);
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _agreed
                ? () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Payment Successful!'),
                      content: Text('₹${w['visitCharge']} visiting charge paid via $_selectedPayment.\n${w['name']} is now on the way!'),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingTrackingScreen()));
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B2183)),
                          child: const Text('Track Worker', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  )
                : null,
            icon: const Icon(Icons.lock_outline, size: 18),
            label: Text('Pay ₹${w['visitCharge']} & Confirm', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
            style: ElevatedButton.styleFrom(
              backgroundColor: _agreed ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
      ),
    );
  }
}
