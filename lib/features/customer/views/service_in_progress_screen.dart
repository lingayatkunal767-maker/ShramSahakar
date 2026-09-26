import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_screen.dart';
import 'work_completed_screen.dart';

class ServiceInProgressScreen extends StatelessWidget {
  const ServiceInProgressScreen({super.key});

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
            _buildInProgressBanner(),
            const SizedBox(height: 16),
            _buildWorkerCard(context),
            const SizedBox(height: 16),
            _buildActionButtons(context),
            const SizedBox(height: 16),
            _buildServiceDetailsCard(),
            const SizedBox(height: 16),
            _buildApprovedEstimateCard(),
            const SizedBox(height: 16),
            _buildServiceProgressCard(),
            const SizedBox(height: 16),
            _buildPaymentSummaryCard(),
            const SizedBox(height: 16),
            _buildInfoNote(),
            const SizedBox(height: 32),

            // --- DEMO BUTTON ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFF59E0B)),
              ),
              child: Column(
                children: [
                  Text('🔧 Demo Mode', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF92400E))),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkCompletedScreen())),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF59E0B), foregroundColor: Colors.white),
                      child: Text(languageProvider.customerStrings.simulateWorkerMarkedWorkComplete, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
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
      title: Text(languageProvider.customerStrings.requests, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildInProgressBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: Color(0xFFEFF6FF), shape: BoxShape.circle),
            child: const Icon(Icons.build, color: Color(0xFF1E3A8A), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(languageProvider.customerStrings.serviceStarted, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                Text('Ramesh Patil is working on your request.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
            child: Text('In\nProgress', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF1E3A8A)), textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(radius: 28, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 30)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                    Text('Plumber · Shivshakti Kamgar Seva Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                      const SizedBox(width: 4),
                      Text(languageProvider.customerStrings.verifiedWorker, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF16A34A), fontWeight: FontWeight.w600)),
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
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _actionBtn(context, Icons.chat_bubble_outline, 'Chat', onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(workerName: 'Ramesh Kumar')));
        }),
        _actionBtn(context, Icons.message_outlined, 'Message'),
        _actionBtn(context, Icons.phone_outlined, 'Call'),
        _actionBtn(context, Icons.location_on, 'Track', active: true),
      ],
    );
  }

  Widget _actionBtn(BuildContext context, IconData icon, String label, {bool active = false, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label tapped'))),
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: active ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 22, color: active ? Colors.white : const Color(0xFF4B5563)),
          ),
          const SizedBox(height: 6),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
        ],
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
          Text(languageProvider.customerStrings.serviceDetails, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          _detailRow(Icons.build_outlined, 'Service', 'Plumbing'),
          const SizedBox(height: 8),
          _detailRow(Icons.warning_amber_outlined, 'Problem', 'Kitchen sink is leaking.'),
          const SizedBox(height: 8),
          _detailRow(Icons.access_time, 'Started', 'Today • 6:20 PM'),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6B7280)),
        const SizedBox(width: 10),
        Text('$label  ', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
        Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
      ],
    );
  }

  Widget _buildApprovedEstimateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.approvedEstimate, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
                child: Row(children: [
                  const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                  const SizedBox(width: 4),
                  Text(languageProvider.customerStrings.approved, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
                ]),
              ),
            ],
          ),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          _estimateRow('Labour', '₹300'),
          const SizedBox(height: 6),
          _estimateRow('Material', '₹250'),
          const SizedBox(height: 6),
          _estimateRow('Additional', '₹0'),
          const Divider(height: 16, color: Color(0xFFE5E7EB)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(languageProvider.customerStrings.serviceTotal, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
            Text('₹550', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          ]),
        ],
      ),
    );
  }

  Widget _estimateRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
    ]);
  }

  Widget _buildServiceProgressCard() {
    final steps = [
      {'label': 'Request Sent & Accepted', 'done': true, 'active': false, 'sub': ''},
      {'label': 'Worker Arrived & Inspected', 'done': true, 'active': false, 'sub': ''},
      {'label': 'Service In Progress', 'done': false, 'active': true, 'sub': 'Replacing damaged pipe and checking connection.\n⏱ Est 2 hours remaining'},
      {'label': 'Work Completed & Final Payment', 'done': false, 'active': false, 'sub': ''},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.serviceProgress, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            final s = steps[i];
            final isDone = s['done'] as bool;
            final isActive = s['active'] as bool;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(children: [
                  Container(
                    width: 24, height: 24,
                    decoration: BoxDecoration(
                      color: isDone ? const Color(0xFF16A34A) : isActive ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: isDone ? const Icon(Icons.check, color: Colors.white, size: 14) : isActive ? const Icon(Icons.radio_button_checked, color: Colors.white, size: 14) : null,
                  ),
                  if (!isLast) Container(width: 2, height: 40, color: isDone ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB)),
                ]),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s['label'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: (isDone || isActive) ? FontWeight.w600 : FontWeight.w400, color: (isDone || isActive) ? const Color(0xFF111827) : const Color(0xFF9CA3AF))),
                        if ((s['sub'] as String).isNotEmpty)
                          Padding(padding: const EdgeInsets.only(top: 4), child: Text(s['sub'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280), height: 1.4))),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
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
          Text(languageProvider.customerStrings.paymentSummary, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Visiting / Inspection\n₹100', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563), height: 1.4)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
              child: Text(languageProvider.customerStrings.paidCaps, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
            ),
          ]),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(languageProvider.customerStrings.servicePayment, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
              Text('Est. ₹550', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF))),
            ])),
            Text('Not Paid Yet\nPay after completion', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF), height: 1.4), textAlign: TextAlign.right),
          ]),
        ],
      ),
    );
  }

  Widget _buildInfoNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 16, color: Color(0xFF1E3A8A)),
          const SizedBox(width: 8),
          Expanded(child: Text(languageProvider.customerStrings.yourServiceIsCurrentlyInProgress, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A), height: 1.4))),
        ],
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
            ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: 'service_in_progress'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('service_in_progress'),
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
