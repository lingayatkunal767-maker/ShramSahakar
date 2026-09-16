import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'select_services_screen.dart';
import '../../../l10n/language_provider.dart';

class SelectCooperativeSocietyScreen extends StatefulWidget {
  const SelectCooperativeSocietyScreen({super.key});

  @override
  State<SelectCooperativeSocietyScreen> createState() =>
      _SelectCooperativeSocietyScreenState();
}

class _SelectCooperativeSocietyScreenState
    extends State<SelectCooperativeSocietyScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _societies = [
    {
      'name': 'Seva Shram Cooperative Society',
      'location': 'Pune, Maharashtra',
      'distance': '2.4 km',
      'rating': '4.8',
      'workers': '125',
    },
    {
      'name': 'Janata Kamgar Sahakari Society',
      'location': 'Pune, Maharashtra',
      'distance': '3.1 km',
      'rating': '4.6',
      'workers': '98',
    },
    {
      'name': 'Shramik Vikas Cooperative Society',
      'location': 'Pune, Maharashtra',
      'distance': '4.7 km',
      'rating': '4.5',
      'workers': '76',
    },
    {
      'name': 'Maitri Cooperative Society',
      'location': 'Pune, Maharashtra',
      'distance': '5.3 km',
      'rating': '4.4',
      'workers': '64',
    },
    {
      'name': 'Ekta Kamgar Sahakari Society',
      'location': 'Pune, Maharashtra',
      'distance': '6.8 km',
      'rating': '4.3',
      'workers': '88',
    },
    {
      'name': 'Navnirman Shramik Sahakari Society',
      'location': 'Pune, Maharashtra',
      'distance': '7.5 km',
      'rating': '4.7',
      'workers': '110',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = languageProvider.customerStrings;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: _buildAppBar(context),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 16.0,
              bottom: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(s),
                const SizedBox(height: 24),
                _buildSearchAndFilter(s),
                const SizedBox(height: 20),
                Text(
                  s.nearbySocieties,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(
                  _societies.length,
                  (index) => _buildSocietyCard(index, s),
                ),
                const SizedBox(height: 16),
                _buildInfoCard(s),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final selectedSociety =
                          _societies[_selectedIndex]['name'] as String;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SelectServicesScreen(
                            societyName: selectedSociety,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1C003D),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          s.continueBtnLabel,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF1C003D)),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildHeader(dynamic s) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.selectCooperativeSociety,
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1C003D),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.chooseSocietyForBulkOrder,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF6B7280),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Icon(
              Icons.business,
              size: 36,
              color: Color(0xFF1C003D),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilter(dynamic s) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: TextField(
              style: GoogleFonts.inter(fontSize: 14),
              decoration: InputDecoration(
                hintText: s.searchSocietyNameOrLocation,
                hintStyle: GoogleFonts.inter(
                  color: const Color(0xFF9CA3AF),
                  fontSize: 13,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFF9CA3AF),
                  size: 20,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.filter_alt_outlined,
                color: Color(0xFF1C003D),
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                s.filter,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C003D),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSocietyCard(int index, dynamic s) {
    final society = _societies[index];
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF1C003D) : const Color(0xFFE5E7EB),
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF1C003D).withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: Color(0xFFF5F3FF),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.location_city,
                  color: Color(0xFF1C003D),
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.getSocietyName(society['name']),
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${s.puneMaharashtra} • ${society['distance']}',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF6B7280),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 14,
                        color: Color(0xFF1C003D),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        society['rating'],
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1C003D),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                          width: 1, height: 12, color: const Color(0xFFD1D5DB)),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.people_outline,
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          s.workersCount(society['workers']),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF6B7280),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF1C003D) : Colors.white,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF1C003D)
                      : const Color(0xFFD1D5DB),
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(dynamic s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info,
            color: Color(0xFF1C003D),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.whyChooseASociety,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.societiesProvideTrustedWorkers,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(Icons.people, color: Color(0xFF1C003D)),
            ),
          ),
        ],
      ),
    );
  }
}
