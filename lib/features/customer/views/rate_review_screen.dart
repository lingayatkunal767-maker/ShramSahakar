import 'package:flutter/material.dart';
import 'package:sih_app/core/widgets/voice_guide_wrapper.dart';
import 'package:sih_app/core/services/voice_navigation_service.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import 'manual_invoice_screen.dart';

class RateReviewScreen extends StatefulWidget {
  final String workerName;
  final String service;
  const RateReviewScreen({super.key, this.workerName = 'Ramesh Patil', this.service = 'Kitchen Sink Repair'});

  @override
  State<RateReviewScreen> createState() => _RateReviewScreenState();
}

class _RateReviewScreenState extends State<RateReviewScreen> {
  final _reviewController = TextEditingController();
  final Map<String, int> _ratings = {
    'Worker Behavior': 0,
    'Punctuality (On Time)': 0,
    'Work Efficiency': 0,
    'Technical Skill': 0,
    'Value for Money': 0,
  };
  bool? _recommend;
  bool _anonymous = false;

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildServiceCompletedHeader(),
                  const SizedBox(height: 20),
                  _buildWorkerCard(),
                  const SizedBox(height: 20),
                  _buildDetailedAssessment(),
                  const SizedBox(height: 20),
                  _buildWriteReview(),
                  const SizedBox(height: 20),
                  _buildRecommendSection(),
                  const SizedBox(height: 16),
                  _buildAnonymousToggle(),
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
      title: Text(languageProvider.customerStrings.requests, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Color(0xFF4B2183)), onPressed: () {}),
        const CircleAvatar(radius: 16, backgroundColor: Color(0xFF4B2183), child: Icon(Icons.person, color: Colors.white, size: 18)),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildServiceCompletedHeader() {
    return Center(
      child: Column(children: [
        Container(
          width: 64, height: 64,
          decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
          child: const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 32),
        ),
        const SizedBox(height: 12),
        Text(languageProvider.customerStrings.serviceCompleted, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
        const SizedBox(height: 4),
        Text('Your service with ${widget.workerName} is complete.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {},
          child: Text(languageProvider.customerStrings.howWasYourExperience, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF4B2183), decoration: TextDecoration.underline)),
        ),
      ]),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundColor: Colors.grey[200], child: const Icon(Icons.person, color: Colors.grey, size: 30)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(widget.workerName, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(width: 6),
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
            ]),
            Text('Shivshakti Kamgar Seva Society', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
            Row(children: [
              const Icon(Icons.build_outlined, size: 12, color: Color(0xFF6B7280)),
              const SizedBox(width: 4),
              Text(widget.service, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
            ]),
            Row(children: [
              const Icon(Icons.calendar_today_outlined, size: 12, color: Color(0xFF6B7280)),
              const SizedBox(width: 4),
              Text(languageProvider.customerStrings.completedToday, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
            ]),
          ])),
        ],
      ),
    );
  }

  Widget _buildDetailedAssessment() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(languageProvider.customerStrings.detailedAssessment, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
        const SizedBox(height: 12),
        ..._ratings.keys.map((category) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(category, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151)))),
              Row(
                children: List.generate(5, (i) => GestureDetector(
                  onTap: () => setState(() => _ratings[category] = i + 1),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Icon(
                      i < (_ratings[category] ?? 0) ? Icons.star : Icons.star_border,
                      size: 24,
                      color: i < (_ratings[category] ?? 0) ? const Color(0xFFF59E0B) : const Color(0xFFD1D5DB),
                    ),
                  ),
                )),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildWriteReview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(languageProvider.customerStrings.writeAReview, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
        const SizedBox(height: 10),
        TextField(
          controller: _reviewController,
          maxLines: 4,
          maxLength: 500,
          style: GoogleFonts.inter(fontSize: 13),
          decoration: InputDecoration(
            hintText: 'Tell us about your experience...',
            hintStyle: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF9CA3AF)),
            contentPadding: const EdgeInsets.all(14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF4B2183))),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(languageProvider.customerStrings.wouldYouRecommendThisWorker, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: GestureDetector(
            onTap: () => setState(() => _recommend = true),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _recommend == true ? const Color(0xFFDCFCE7) : const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _recommend == true ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB), width: _recommend == true ? 1.5 : 1),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.thumb_up_outlined, color: _recommend == true ? const Color(0xFF16A34A) : const Color(0xFF6B7280), size: 18),
                const SizedBox(width: 8),
                Text(languageProvider.customerStrings.yes, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _recommend == true ? const Color(0xFF16A34A) : const Color(0xFF6B7280))),
              ]),
            ),
          )),
          const SizedBox(width: 12),
          Expanded(child: GestureDetector(
            onTap: () => setState(() => _recommend = false),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _recommend == false ? const Color(0xFFFEE2E2) : const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _recommend == false ? Colors.red : const Color(0xFFE5E7EB), width: _recommend == false ? 1.5 : 1),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.thumb_down_outlined, color: _recommend == false ? Colors.red : const Color(0xFF6B7280), size: 18),
                const SizedBox(width: 8),
                Text(languageProvider.customerStrings.no, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _recommend == false ? Colors.red : const Color(0xFF6B7280))),
              ]),
            ),
          )),
        ]),
      ],
    );
  }

  Widget _buildAnonymousToggle() {
    return Row(children: [
      Checkbox(value: _anonymous, onChanged: (v) => setState(() => _anonymous = v ?? false), activeColor: const Color(0xFF4B2183)),
      Text(languageProvider.customerStrings.postMyReviewAnonymously, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151))),
    ]);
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
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ManualInvoiceScreen(workerName: widget.workerName, service: widget.service)));
                },
                icon: const Icon(Icons.send_outlined, size: 18),
                label: Text(languageProvider.customerStrings.submitReview, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4B2183),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ManualInvoiceScreen(workerName: widget.workerName, service: widget.service))),
              child: Text(languageProvider.customerStrings.skipForNow, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF6B7280))),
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
            const VoiceGuide(featureKey: 'rate_review'),
            GestureDetector(
              onTap: () => VoiceNavigationService.instance.toggleVoiceNavigation('rate_review'),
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
