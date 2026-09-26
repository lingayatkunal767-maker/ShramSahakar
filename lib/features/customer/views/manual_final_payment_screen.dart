import 'package:flutter/material.dart';
import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment_success_screen.dart';

class ManualFinalPaymentScreen extends StatefulWidget {
  final String workerName;
  final String? service;
  const ManualFinalPaymentScreen({
    super.key,
    this.workerName = 'Ramesh Patil',
    this.service,
  });

  @override
  State<ManualFinalPaymentScreen> createState() => _ManualFinalPaymentScreenState();
}

class _ManualFinalPaymentScreenState extends State<ManualFinalPaymentScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  String _selectedPayment = 'UPI';
  final _upiController = TextEditingController();
  bool _agreed = false;

  late final _paymentMethods = [
    {'id': 'UPI', 'label': 'UPI', 'icon': Icons.account_balance_wallet_outlined, 'sub': c.payUsingPreferredUpiApp},
    {'id': 'Debit/Credit Card', 'label': 'Debit/Credit Card', 'icon': Icons.credit_card_outlined, 'sub': null},
    {'id': c.netBanking, 'label': c.netBanking, 'icon': Icons.account_balance_outlined, 'sub': null},
    {'id': c.wallet, 'label': c.wallet, 'icon': Icons.wallet_outlined, 'sub': null},
    {'id': 'Cash', 'label': 'Cash (Pay directly to worker)', 'icon': Icons.money, 'sub': null},
  ];

  @override
  void dispose() {
    _upiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      bottomNavigationBar: _buildFooter(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBanner(),
                  const SizedBox(height: 16),
                  _buildWorkerCard(),
                  const SizedBox(height: 16),
                  _buildAmountDueCard(),
                  const SizedBox(height: 16),
                  _buildPaymentBreakdown(),
                  const SizedBox(height: 20),
                  Text('Choose Payment Method', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  const SizedBox(height: 12),
                  ..._paymentMethods.map((m) => _buildPaymentOption(m)),
                  const SizedBox(height: 12),
                  _buildSecureNote(),
                  const SizedBox(height: 12),
                  _buildAgreementCheckbox(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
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
      title: Text('Requests', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildTopBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF032B5E), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.info_outline, color: Color(0xFF93C5FD), size: 16),
            const SizedBox(width: 8),
            Text('Final Payment', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
          ]),
          const SizedBox(height: 4),
          Text('Your service has been completed.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF93C5FD))),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
            child: Text('Payment Pending', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFFFCD34D))),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(radius: 26, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 28)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.workerName, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                Text('Plumber', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                Row(children: [
                  const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                  const SizedBox(width: 4),
                  Text('Verified Cooperative Worker', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF16A34A), fontWeight: FontWeight.w500)),
                ]),
              ])),
            ],
          ),
          const Divider(height: 16, color: Color(0xFFE5E7EB)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _detailCol(c.service, widget.service ?? c.kitchenSinkRepair),
              _detailCol(c.status, c.completed, valueColor: const Color(0xFF16A34A)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailCol(String label, String value, {Color? valueColor}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: valueColor ?? const Color(0xFF111827))),
    ]);
  }

  Widget _buildAmountDueCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF4B2183), borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Text('AMOUNT DUE NOW', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white70, letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text('₹550', style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white)),
        Text(c.finalServiceAmount, style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
      ]),
    );
  }

  Widget _buildPaymentBreakdown() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Payment Breakdown', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 12),
          _breakdownRow(c.serviceAmount, '₹550'),
          const SizedBox(height: 8),
          _breakdownRow(c.visitingCharge, '₹100', strikethrough: true),
          const SizedBox(height: 8),
          _breakdownRow(c.visitingChargeStatus, '', isStatus: true),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          _breakdownRow(c.totalProjectCost, '₹650'),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Amount Due Now', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
            Text('₹550', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
          ]),
        ],
      ),
    );
  }

  Widget _breakdownRow(String label, String value, {bool strikethrough = false, bool isStatus = false}) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
      if (isStatus)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
          child: Text('PAID', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
        )
      else
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827), decoration: strikethrough ? TextDecoration.lineThrough : null)),
    ]);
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
          border: Border.all(color: isSelected ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB), width: isSelected ? 1.5 : 1.0),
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
                  // ignore: deprecated_member_use
                  groupValue: _selectedPayment,
                  // ignore: deprecated_member_use
                  onChanged: (v) => setState(() => _selectedPayment = v!),
                  activeColor: const Color(0xFF4B2183),
                ),
              ]),
            ),
            if (isSelected && method['id'] == 'UPI') ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(method['sub'] as String, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _upiController,
                      style: GoogleFonts.inter(fontSize: 13),
                      decoration: InputDecoration(
                        hintText: c.enterUpiId,
                        hintStyle: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _agreed ? () => _processPayment(context) : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4B2183),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Text('Verify & Pay', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSecureNote() {
    return Row(children: [
      const Icon(Icons.lock_outline, size: 14, color: Color(0xFF16A34A)),
      const SizedBox(width: 6),
      Expanded(child: Text('Secure Payment · Your payment information is protected.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)))),
    ]);
  }

  Widget _buildAgreementCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              child: Text(c.agreeToPay550, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), height: 1.4)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: (_agreed) ? () => _processPayment(context) : null,
            icon: const Icon(Icons.lock_outline, size: 18),
            label: Text(c.pay550, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700)),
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

  void _processPayment(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentSuccessScreen(
      workerName: widget.workerName,
      service: widget.service ?? c.kitchenSinkRepair,
      paymentMethod: _selectedPayment,
      isFinalPayment: true,
    )));
  }
}
