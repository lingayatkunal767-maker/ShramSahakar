import 'package:flutter/material.dart';
import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'manual_booking_form_screen.dart';

class ManualWorkerProfileScreen extends StatelessWidget {
  final Map<String, dynamic> worker;
  const ManualWorkerProfileScreen({super.key, required this.worker});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildSocietyCard(),
            const SizedBox(height: 24),
            _buildSectionTitle(languageProvider.customerStrings.aboutSectionTitle),
            const SizedBox(height: 8),
            Text(
              languageProvider.customerStrings.experiencedPlumberSpecializingDesc,
              style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF4B5563), height: 1.5),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(languageProvider.customerStrings.experienceAndSkills),
            const SizedBox(height: 12),
            _buildExperienceRow(),
            const SizedBox(height: 12),
            _buildSkillsWrap(),
            const SizedBox(height: 24),
            _buildSectionTitle(languageProvider.customerStrings.serviceAndPricing),
            const SizedBox(height: 12),
            _buildPricingCard(),
            const SizedBox(height: 24),
            _buildAvailabilitySection(),
            const SizedBox(height: 24),
            _buildRequestSummarySection(),
            const SizedBox(height: 24),
            _buildReviewsSection(),
            const SizedBox(height: 100), // Space for bottom button
          ],
        ),
      ),
      bottomSheet: _buildBottomBar(context),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: worker['color'] as Color,
              child: Text(worker['initials'] as String, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
            Positioned(
              bottom: -2,
              right: -2,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(2),
                child: const Icon(Icons.verified, color: Color(0xFF16A34A), size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                worker['name'] as String,
                style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764)),
              ),
              const SizedBox(height: 4),
              Text(
                worker['category'] as String,
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF4B5563)),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 16),
                  const SizedBox(width: 4),
                  Text('${worker['rating']}', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  Text(' (${worker['reviews']} Jobs)', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
                  const SizedBox(width: 8),
                  const Text('•', style: TextStyle(color: Color(0xFF9CA3AF))),
                  const SizedBox(width: 8),
                  const Icon(Icons.location_on_outlined, color: Color(0xFF6B7280), size: 14),
                  const SizedBox(width: 2),
                  Text(worker['distance'] as String, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280))),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSocietyCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.apartment_rounded, color: Color(0xFF4B2183), size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(worker['society'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                    const SizedBox(height: 2),
                    Text(languageProvider.customerStrings.activeMemberLocation, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
              const SizedBox(width: 4),
              Text('Identity Verified', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
              const SizedBox(width: 16),
              const Icon(Icons.handyman, color: Color(0xFF16A34A), size: 14),
              const SizedBox(width: 4),
              Text('Skills Verified', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Experience', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                const SizedBox(height: 2),
                Text(worker['experience'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Jobs', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                const SizedBox(height: 2),
                Text('${worker['jobs']} Jobs', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsWrap() {
    final skills = worker['skills'] as List<String>;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills.map((s) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFDBEAFE),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(s, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF1E3A8A))),
      )).toList(),
    );
  }

  Widget _buildPricingCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _pricingRow(languageProvider.customerStrings.basicLabour, languageProvider.customerStrings.from300, isBold: true),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          _pricingRow('Visiting/Inspection', '₹100', isBold: true),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          _pricingRow(languageProvider.customerStrings.material, languageProvider.customerStrings.atCost, isBold: false),
          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xFFF9FAFB),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: Color(0xFF6B7280), size: 14),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Final service cost will be provided after inspection.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pricingRow(String label, String value, {required bool isBold}) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151))),
          Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: isBold ? FontWeight.w700 : FontWeight.w500, color: const Color(0xFF111827))),
        ],
      ),
    );
  }

  Widget _buildAvailabilitySection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle(languageProvider.customerStrings.availabilitySectionTitle),
            Text(languageProvider.customerStrings.viewSchedule, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF2563EB))),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFECFDF5),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFD1FAE5)),
          ),
          child: Row(
            children: [
              const Icon(Icons.calendar_today_rounded, color: Color(0xFF059669), size: 20),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Today Available', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF059669))),
                  const SizedBox(height: 2),
                  Text(languageProvider.customerStrings.requestedTime6pm, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRequestSummarySection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle(languageProvider.customerStrings.yourRequestSummary),
            Text('Edit Request', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF2563EB))),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  'assets/images/plumbing_issue.jpg',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 50, height: 50, color: Colors.grey[300],
                    child: const Icon(Icons.image, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Plumbing', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                    const SizedBox(height: 4),
                    Text(languageProvider.customerStrings.kitchenSinkIsLeaking, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 12, color: Color(0xFF6B7280)),
                        const SizedBox(width: 4),
                        Text(languageProvider.customerStrings.today6pmBulleted, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                        const SizedBox(width: 8),
                        const Icon(Icons.location_on_outlined, size: 12, color: Color(0xFF6B7280)),
                        const SizedBox(width: 4),
                        Text(languageProvider.customerStrings.ahmednagar, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle(languageProvider.customerStrings.reviews),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star, color: Color(0xFFF59E0B), size: 24),
            const SizedBox(width: 8),
            Text('4.8/5', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  '(${worker['reviews']} reviews)', 
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280)),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),
            Text(languageProvider.customerStrings.viewAllReviews, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF2563EB))),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFF16A34A), borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.white, size: 10),
                        const SizedBox(width: 4),
                        Text('Verified Customer', style: GoogleFonts.inter(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  Text(languageProvider.customerStrings.twoDaysAgo, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                ],
              ),
              const SizedBox(height: 8),
              Text('"Very professional and completed the work properly."', style: GoogleFonts.inter(fontSize: 13, fontStyle: FontStyle.italic, color: const Color(0xFF4B5563))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: const Color(0xFF374151)));
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ManualBookingFormScreen(
                    worker: worker,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B0764),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Book ${worker['name'].split(' ')[0]} Now', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );
  }
}
