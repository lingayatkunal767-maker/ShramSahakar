import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_screen.dart';
import 'manual_final_payment_screen.dart';

class FinalBillScreen extends StatefulWidget {
  const FinalBillScreen({super.key});

  @override
  State<FinalBillScreen> createState() => _FinalBillScreenState();
}

class _FinalBillScreenState extends State<FinalBillScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  bool _reviewConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          _buildProgressBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFinalBillBanner(),
                  const SizedBox(height: 16),
                  _buildWorkerCard(),
                  const SizedBox(height: 16),
                  _buildServiceSummaryCard(),
                  const SizedBox(height: 16),
                  _buildFinalBillCard(),
                  const SizedBox(height: 16),
                  _buildTotalCard(),
                  const SizedBox(height: 16),
                  _buildConfirmCheckbox(),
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

  Widget _buildProgressBar() {
    final steps = ['Request', 'Accepted', 'Arrived', 'Completed', 'Pay Bill'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: List.generate(steps.length, (i) {
          final isLast = i == steps.length - 1;
          final isDone = i < 4;
          return Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: isDone ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked, size: 10, color: isDone ? const Color(0xFF16A34A) : const Color(0xFFD1D5DB)),
                          const SizedBox(width: 2),
                          Flexible(child: Text(steps[i], style: GoogleFonts.inter(fontSize: 8, color: isDone ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: isDone ? FontWeight.w600 : FontWeight.w400), overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!isLast) const SizedBox(width: 4),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFinalBillBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFDBEAFE))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: Color(0xFF1E3A8A), shape: BoxShape.circle),
            child: const Icon(Icons.check, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Final Bill Ready', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF1E3A8A))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(8)),
                      child: Text('Payment Pending', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF92400E))),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Your service has been completed. Please review the final charges.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A), height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          CircleAvatar(radius: 24, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                Text('Plumber · Shivshakti Kamgar Seva Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                Row(children: [
                  const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                  const SizedBox(width: 4),
                  Text('Verified Cooperative Worker', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF16A34A))),
                ]),
              ],
            ),
          ),
          Row(children: [
            const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
            const SizedBox(width: 4),
            Text('4.8', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
          ]),
        ],
      ),
    );
  }

  Widget _buildServiceSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Service Summary', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 12),
          _summaryRow('Service:', 'Plumbing'),
          _summaryRow('Problem:', 'Kitchen sink is leaking.'),
          _summaryRow('Work Done:', 'Damaged pipe replaced, water connection repaired, and sink leakage tested successfully.'),
          _summaryRow('Date:', 'Today'),
          _summaryRow('Location:', 'Ahmednagar, Maharashtra'),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 80, child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280)))),
          Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827), height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildFinalBillCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Final Bill', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 12),
          _billRow('Labour Charges', '₹300'),
          const SizedBox(height: 8),
          _billRow('Materials', '₹250'),
          const SizedBox(height: 8),
          _billRow('Additional Work', '₹0'),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('FINAL SERVICE AMOUNT', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
              Text('₹550', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                Text('Visiting / Inspection Charge  ', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                Text('₹100', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF), decoration: TextDecoration.lineThrough)),
              ]),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
                child: Text('✓ PAID', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _billRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
    ]);
  }

  Widget _buildTotalCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDD6FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Text('Total Project Cost:\n(₹100 Paid + ₹550 Due)', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B2183), height: 1.4))),
            Text('₹650', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          ]),
          const Divider(height: 20, color: Color(0xFFDDD6FE)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Amount Due Now', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
            Text('₹550', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
          ]),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, size: 12, color: Color(0xFF6B7280)),
              const SizedBox(width: 6),
              Expanded(child: Text('Bill includes the approved service work and any additional work/materials recorded by the worker.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280), height: 1.4))),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, size: 12, color: Color(0xFF6B7280)),
              const SizedBox(width: 6),
              Expanded(child: Text('No additional charges.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _reviewConfirmed,
          onChanged: (v) => setState(() => _reviewConfirmed = v ?? false),
          activeColor: const Color(0xFF4B2183),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _reviewConfirmed = !_reviewConfirmed),
            child: Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text(
                'I have reviewed the final bill and confirm the work is completed satisfactorily.',
                style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), height: 1.4),
              ),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _reviewConfirmed
                    ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManualFinalPaymentScreen()))
                    : () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(c.pleaseConfirmYouHave))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _reviewConfirmed ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Proceed to Pay ₹550', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(workerName: 'Ramesh Kumar')));
                    },
                    icon: const Icon(Icons.chat_bubble_outline, size: 16),
                    label: Text('Chat', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF374151),
                      side: const BorderSide(color: Color(0xFFD1D5DB)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(c.callingWorker))),
                    icon: const Icon(Icons.phone_outlined, size: 16),
                    label: Text('Call', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF374151),
                      side: const BorderSide(color: Color(0xFFD1D5DB)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
