import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'service_in_progress_screen.dart';
import 'customer_home_screen.dart';

class EstimateReviewScreen extends StatefulWidget {
  const EstimateReviewScreen({super.key});

  @override
  State<EstimateReviewScreen> createState() => _EstimateReviewScreenState();
}

class _EstimateReviewScreenState extends State<EstimateReviewScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildEstimateReadyBanner(),
                  const SizedBox(height: 16),
                  _buildWorkerCard(),
                  const SizedBox(height: 16),
                  _buildProblemCard(),
                  const SizedBox(height: 16),
                  _buildEstimatedCostCard(),
                  const SizedBox(height: 16),
                  _buildVisitingChargeCard(),
                  const SizedBox(height: 16),
                  _buildProjectSummaryCard(),
                  const SizedBox(height: 16),
                  _buildCompletionCard(),
                  const SizedBox(height: 16),
                  _buildNoteBox(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            _buildFooter(context),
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
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(languageProvider.customerStrings.requests, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildEstimateReadyBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF86EFAC)),
      ),
      child: Column(
        children: [
          Row(children: [
            const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 20),
            const SizedBox(width: 8),
            Text(languageProvider.customerStrings.estimateReady, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
          ]),
          const SizedBox(height: 6),
          Text('Ramesh Patil has completed the inspection and sent you a service estimate.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF166534))),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF86EFAC))),
            child: Text(languageProvider.customerStrings.waitingForYourApproval, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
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
              CircleAvatar(radius: 28, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 30)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ramesh Patil', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                    Text(languageProvider.customerStrings.plumber, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
                    Row(children: [
                      const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                      const SizedBox(width: 4),
                      Expanded(child: Text(languageProvider.customerStrings.verifiedCooperativeWorker, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF16A34A)))),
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
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(20)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
                const SizedBox(width: 6),
                Text(languageProvider.customerStrings.inspectionCompleted, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProblemCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.problem, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 12),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(width: 60, height: 60, color: Colors.grey[200], child: const Icon(Icons.plumbing, color: Colors.grey)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text('Kitchen sink is leaking.', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827)))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstimatedCostCard() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(languageProvider.customerStrings.estimatedServiceCost, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
                const SizedBox(height: 12),
                _costRow('Labour Charges', '₹300'),
                const SizedBox(height: 8),
                _costRow('Material Charges', '₹250'),
                const SizedBox(height: 8),
                _costRow('Additional Charges', '₹0'),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFF4B2183),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(11), bottomRight: Radius.circular(11)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(languageProvider.customerStrings.serviceCost, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('₹550', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _costRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
        Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
      ],
    );
  }

  Widget _buildVisitingChargeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.visitingInspectionCharge, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.amount, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
              Row(children: [
                Text('₹100', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
                const SizedBox(width: 6),
                Text('— PAID ✓', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF16A34A), fontWeight: FontWeight.w600)),
              ]),
            ],
          ),
          const SizedBox(height: 8),
          Text('This charge was paid for the worker\'s visit and inspection.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
        ],
      ),
    );
  }

  Widget _buildProjectSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.projectSummary, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 12),
          _costRow('Service Cost', '₹550'),
          const SizedBox(height: 8),
          _costRow('Visiting Charge (Already Paid)', '₹100'),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _costRow('Total Project Value', '₹650'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.customerStrings.amountDueNow, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
              Text('₹0', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.completionWorkDetails, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.access_time, size: 14, color: Color(0xFF6B7280)),
            const SizedBox(width: 8),
            Expanded(child: Text('Estimated Completion: 2–3 hours (Expected today)', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563)))),
          ]),
          const SizedBox(height: 12),
          Text(languageProvider.customerStrings.workIncluded, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF374151))),
          const SizedBox(height: 6),
          ...[
            'Remove damaged pipe',
            'Install replacement pipe',
            'Test connection',
            'Clean work area',
          ].map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(children: [
              const Icon(Icons.check, size: 14, color: Color(0xFF16A34A)),
              const SizedBox(width: 8),
              Text(item, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF374151))),
            ]),
          )),
        ],
      ),
    );
  }

  Widget _buildNoteBox() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 16, color: Color(0xFF6B7280)),
          const SizedBox(width: 8),
          Expanded(child: Text(languageProvider.customerStrings.pleaseReviewEstimate, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563), height: 1.4))),
        ],
      ),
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
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceInProgressScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4B2183),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(languageProvider.customerStrings.acceptStartService, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: Text(c.declineService),
                        content: Text(c.areYouSureYou),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(c.no)),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(dialogContext); // Close dialog
                              
                              // Show cancellation message
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(languageProvider.customerStrings.serviceHasBeenCancelled, style: GoogleFonts.inter()),
                                  backgroundColor: const Color(0xFFDC2626), // Red color for cancellation
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                              
                              // Navigate to home screen
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
                                (route) => false, // Remove all previous routes
                              );
                            }, 
                            child: Text(languageProvider.customerStrings.yesDecline, style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFD1D5DB)),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(languageProvider.customerStrings.declineService, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF374151))),
                ),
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
            ListenableBuilder(
      listenable: VoiceNavigationService.instance,
      builder: (context, _) {
        final isActive = VoiceNavigationService.instance.isVoiceNavigationActive;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const VoiceGuide(featureKey: 'estimate_review'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('estimate_review'),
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), size: 22),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
      ],
    );
  }
}
