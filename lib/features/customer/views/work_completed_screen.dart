import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'final_bill_screen.dart';
import 'chat_screen.dart';

class WorkCompletedScreen extends StatelessWidget {
  CustomerStrings get c => languageProvider.customerStrings;

  const WorkCompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCompletedBanner(),
            const SizedBox(height: 16),
            _buildWorkerCard(context),
            const SizedBox(height: 16),
            _buildServiceDetailsCard(),
            const SizedBox(height: 16),
            _buildWorkSummaryCard(),
            const SizedBox(height: 16),
            _buildWorkPhotosCard(),
            const SizedBox(height: 16),
            _buildReviewNote(),
            const SizedBox(height: 16),
            _buildPaymentSummaryCard(),
            const SizedBox(height: 16),
            _buildStatusBar(),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FinalBillScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4B2183),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('View Final Bill', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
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
      title: Text('Requests', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildCompletedBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF86EFAC)),
      ),
      child: Column(
        children: [
          Container(
            width: 48, height: 48,
            decoration: const BoxDecoration(color: Color(0xFF16A34A), shape: BoxShape.circle),
            child: const Icon(Icons.check, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 10),
          Text('Work Completed', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
          Text(c.rameshPatilCompletedService, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF166534))),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFF16A34A), borderRadius: BorderRadius.circular(20)),
            child: Text(c.completed, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 30)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                Text(c.plumberVerifiedShivshakti, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                Row(children: [
                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
                  const SizedBox(width: 4),
                  Text('4.8', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                ]),
              ],
            ),
          ),
          Column(children: [
            _iconCircle(Icons.phone_outlined, () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(c.calling)))),
            const SizedBox(height: 6),
            _iconCircle(Icons.message_outlined, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(workerName: 'Ramesh Kumar')));
            }),
          ]),
        ],
      ),
    );
  }

  Widget _iconCircle(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE5E7EB)), shape: BoxShape.circle),
        child: Icon(icon, size: 18, color: const Color(0xFF4B2183)),
      ),
    );
  }

  Widget _buildServiceDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Service Details', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _detailCol(c.service, 'Plumbing')),
              Expanded(child: _detailCol(c.location, c.ahmednagar, textAlign: TextAlign.end)),
            ],
          ),
          const SizedBox(height: 8),
          _detailFullRow(c.problem, c.kitchenSinkIsLeaking),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _detailCol(c.started, c.today620pm)),
              Expanded(child: _detailCol(c.completed, c.today805pm, textAlign: TextAlign.end)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailCol(String label, String value, {TextAlign textAlign = TextAlign.start}) {
    return Column(
      crossAxisAlignment: textAlign == TextAlign.end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827)), textAlign: textAlign),
      ],
    );
  }

  Widget _detailFullRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
      ],
    );
  }

  Widget _buildWorkSummaryCard() {
    final items = [
      c.problemInspected,
      c.requiredRepairCompleted,
      c.waterConnectionChecked,
      c.serviceTested,
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Work Summary', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 8),
          Text(c.workDoneDescription, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563), height: 1.4)),
          const SizedBox(height: 12),
          ...items.map((i) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 16),
              const SizedBox(width: 8),
              Text(i, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151))),
            ]),
          )),
        ],
      ),
    );
  }

  Widget _buildWorkPhotosCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Work Photos', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Before', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                const SizedBox(height: 4),
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Container(height: 100, color: Colors.grey[200], child: const Center(child: Icon(Icons.image_outlined, color: Colors.grey, size: 30)))),
              ])),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('After', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                const SizedBox(height: 4),
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Container(height: 100, color: Colors.grey[200], child: const Center(child: Icon(Icons.check_circle_outline, color: Color(0xFF16A34A), size: 30)))),
              ])),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 16, color: Color(0xFF6B7280)),
          const SizedBox(width: 8),
          Expanded(child: Text('Please check the completed work before proceeding to the final payment. Final bill will be generated next.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563), height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildPaymentSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(c.paymentSummary, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Visiting/Inspection', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            Row(children: [
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
              const SizedBox(width: 4),
              Text('PAID  ₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
            ]),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Approved Service Estimate', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            Text('₹550', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
          ]),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Already Paid Total', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
            Text('₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
                child: Column(children: [
                  Text(c.finalServicePaymentMultiline, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A), height: 1.3), textAlign: TextAlign.center),
                  const SizedBox(height: 4),
                  Text('₹550', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF1E3A8A))),
                ]),
              )),
              const SizedBox(width: 12),
              Expanded(child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(8)),
                child: Column(children: [
                  Text(c.pendingFinalBill, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF92400E), height: 1.3), textAlign: TextAlign.center),
                  const SizedBox(height: 4),
                  Text('Due Now', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF92400E))),
                ]),
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBar() {
    final steps = [c.reqSent, c.workerArrived, c.workComplete, c.finalBill, c.invoice];
    const doneUpTo = 2; // 0-indexed

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(steps.length, (i) {
        final isDone = i <= doneUpTo;
        final isCurrent = i == doneUpTo;
        return Expanded(
          child: Column(children: [
            Container(
              width: 24, height: 24,
              decoration: BoxDecoration(
                color: isDone ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
                shape: BoxShape.circle,
                border: isCurrent ? Border.all(color: const Color(0xFF4B2183), width: 2) : null,
              ),
              child: isDone ? const Icon(Icons.check, color: Colors.white, size: 12) : null,
            ),
            const SizedBox(height: 4),
            Text(steps[i], style: GoogleFonts.inter(fontSize: 9, color: isDone ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: isDone ? FontWeight.w600 : FontWeight.w400), textAlign: TextAlign.center),
          ]),
        );
      }),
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
            _navItem(Icons.home_outlined, c.home, false),
            _navItem(Icons.calendar_today_outlined, c.bookings, true),
            ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: 'work_completed'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('work_completed'),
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
            _navItem(Icons.location_on_outlined, c.tracking, false),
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
