import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_profile_screen.dart';

class AiRecommendedWorkersScreen extends StatelessWidget {
  const AiRecommendedWorkersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void navigateToProfile() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const WorkerProfileScreen()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRequestSummaryBox(),
            const SizedBox(height: 24),
            _buildTitleAndFilter(),
            const SizedBox(height: 16),
            Text(languageProvider.customerStrings.topMatchesForYourRequest,
              style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF111827)),
            ),
            const SizedBox(height: 24),
            _buildBestMatchCard(onBookNow: navigateToProfile),
            const SizedBox(height: 24),
            _buildGoodMatchCard(
              name: 'Suresh Jadhav',
              rating: '4.7',
              reviews: '(98)',
              distance: '3.1 km',
              exp: '4+ Yrs Exp',
              skills: 'Pipe Repair, Bathroom Plumbing',
              visitingPrice: '₹100',
              workingPrice: '₹400',
              onBookNow: navigateToProfile,
            ),
            const SizedBox(height: 24),
            _buildGoodMatchCard(
              name: 'Mahesh More',
              rating: '4.6',
              reviews: '(76)',
              distance: '4.0 km',
              exp: '6+ Yrs Exp',
              skills: 'Leak Repair, Tap Repair',
              visitingPrice: '₹100',
              workingPrice: '₹400',
              onBookNow: navigateToProfile,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFFAFAFA),
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(languageProvider.customerStrings.autoMatchWorkers,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF3B0764),
            ),
          ),
          Text(languageProvider.customerStrings.basedOnYourRequirements,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: const Color(0xFF4B5563),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: const Color(0xFFE5E7EB),
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildRequestSummaryBox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 70,
              height: 70,
              color: Colors.grey[200],
              child: const Icon(Icons.plumbing, color: Colors.grey, size: 30),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(languageProvider.customerStrings.plumbing,
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
                    ),
                    Text(languageProvider.customerStrings.editRequest,
                      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF2563EB)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Kitchen sink is leaking.',
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Today\n• 6:00 PM',
                        style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF6B7280)),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 2,
                      child: Text(languageProvider.customerStrings.ahmednagarMh,
                        style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), height: 1.3),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleAndFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFF4B2183), size: 22),
            const SizedBox(width: 8),
            Text(languageProvider.customerStrings.autoMatch,
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(languageProvider.customerStrings.weMatchedWorkersBasedOn,
                style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF4B5563), height: 1.4),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBestMatchCard({required VoidCallback onBookNow}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF22C55E), width: 1.5), // Green border for Best Match
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey[200],
                      child: const Icon(Icons.person, size: 30, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'Ramesh Patil',
                                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '4.8',
                                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827)),
                                  ),
                                  Text(
                                    ' (128)',
                                    style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(languageProvider.customerStrings.plumber,
                                style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, size: 14, color: Color(0xFF16A34A)), // Green
                                  const SizedBox(width: 4),
                                  Text(
                                    'Nearby: 2.4 km',
                                    style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF16A34A), fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '5+ Yrs Exp • Tap Repair, Pipe Fitting, Leak Repair',
                            style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563), height: 1.4),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Visiting: ₹100', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                                    const SizedBox(height: 2),
                                    Text('Working: ₹400', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: onBookNow,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4B2183),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(languageProvider.customerStrings.bookNow, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  'Match reason: Plumbing specialist.',
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: const Color(0xFF166534)),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF166534), // Dark Green
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: Colors.white, size: 14),
                const SizedBox(width: 4),
                Text(languageProvider.customerStrings.bestMatch,
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGoodMatchCard({
    required String name,
    required String rating,
    required String reviews,
    required String distance,
    required String exp,
    required String skills,
    required String visitingPrice,
    required String workingPrice,
    required VoidCallback onBookNow,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFD1D5DB)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey[200],
                      child: const Icon(Icons.person, size: 30, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  name,
                                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    rating,
                                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827)),
                                  ),
                                  Text(
                                    ' $reviews',
                                    style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B7280)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(languageProvider.customerStrings.plumber,
                                style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)),
                              ),
                              Text(
                                distance,
                                style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$exp • $skills',
                            style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563), height: 1.4),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Visiting: $visitingPrice', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                                    const SizedBox(height: 2),
                                    Text('Working: $workingPrice', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: onBookNow,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4B2183),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(languageProvider.customerStrings.bookNow, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF86EFAC), // Light Green
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: Color(0xFF166534), size: 14),
                const SizedBox(width: 4),
                Text(languageProvider.customerStrings.goodMatch,
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF166534)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
