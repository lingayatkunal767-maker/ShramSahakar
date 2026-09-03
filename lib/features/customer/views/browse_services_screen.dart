import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'manual_booking_screen.dart';

class BrowseServicesScreen extends StatefulWidget {
  final int initialCategory;
  const BrowseServicesScreen({super.key, this.initialCategory = 0});

  @override
  State<BrowseServicesScreen> createState() => _BrowseServicesScreenState();
}

class _BrowseServicesScreenState extends State<BrowseServicesScreen> {
  late int _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.grid_view_rounded, 'label': 'All'},
    {'icon': Icons.plumbing_rounded, 'label': 'Plumbing'},
    {'icon': Icons.bolt_rounded, 'label': 'Electrical'},
    {'icon': Icons.handyman_rounded, 'label': 'Carpentry'},
    {'icon': Icons.format_paint_rounded, 'label': 'Painting'},
    {'icon': Icons.more_horiz_rounded, 'label': 'More'},
  ];

  final List<Map<String, dynamic>> _services = [
    {
      'icon': Icons.plumbing_rounded,
      'bg': Color(0xFFEBF0FF),
      'iconColor': Color(0xFF3812A6),
      'name': 'Plumbing Service',
      'desc': 'Pipe repair, installation, leakage fixing and more.',
      'rating': '4.7',
      'reviews': '1200+',
      'price': '₹399',
    },
    {
      'icon': Icons.bolt_rounded,
      'bg': Color(0xFFFFFBEB),
      'iconColor': Color(0xFFF59E0B),
      'name': 'Electrical Service',
      'desc': 'Wiring, installation, repair of fans, lights, switches and more.',
      'rating': '4.6',
      'reviews': '950+',
      'price': '₹499',
    },
    {
      'icon': Icons.handyman_rounded,
      'bg': Color(0xFFF0FDF4),
      'iconColor': Color(0xFF16A34A),
      'name': 'Carpentry Service',
      'desc': 'Furniture repair, installation, wood work and more.',
      'rating': '4.6',
      'reviews': '800+',
      'price': '₹449',
    },
    {
      'icon': Icons.format_paint_rounded,
      'bg': Color(0xFFF3E8FF),
      'iconColor': Color(0xFF7C3AED),
      'name': 'Painting Service',
      'desc': 'Wall painting, texture, polish and more.',
      'rating': '4.5',
      'reviews': '1100+',
      'price': '₹599',
    },
  ];

  List<Map<String, dynamic>> get _filteredServices {
    if (_selectedCategory == 0) return _services;
    // Category index 1..4 maps to services index 0..3
    final idx = _selectedCategory - 1;
    if (idx < _services.length) return [_services[idx]];
    return _services;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            _buildSearchBar(),
            _buildCategories(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      'Popular Services',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ..._filteredServices
                        .map((s) => _ServiceCard(service: s))
                        .toList(),
                    const SizedBox(height: 16),
                    _buildTrustBanner(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  size: 16, color: Color(0xFF111827)),
            ),
          ),
          Expanded(
            child: Text(
              'Browse Services',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
          ),
          SizedBox(
            width: 36,
            height: 36,
            child: Stack(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.shopping_cart_outlined,
                      size: 18, color: Color(0xFF111827)),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '2',
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: TextField(
                style: GoogleFonts.inter(fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'Search services (e.g., Plumbing, Electrician...)',
                  hintStyle: GoogleFonts.inter(
                      color: const Color(0xFF9CA3AF), fontSize: 12),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: Color(0xFF9CA3AF), size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF3812A6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.filter_list_rounded,
                color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 2),
      child: SizedBox(
        height: 74,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (context, i) {
            final isActive = _selectedCategory == i;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategory = i),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFFF3E8FF)
                          : const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isActive
                            ? const Color(0xFF3812A6)
                            : const Color(0xFFE5E7EB),
                        width: isActive ? 1.5 : 1,
                      ),
                    ),
                    child: Icon(
                      _categories[i]['icon'] as IconData,
                      color: isActive
                          ? const Color(0xFF3812A6)
                          : const Color(0xFF6B7280),
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _categories[i]['label'] as String,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? const Color(0xFF3812A6)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTrustBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF0FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF3812A6).withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.verified_user_rounded,
                color: Color(0xFF3812A6), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Verified & Trusted Professionals',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'All professionals are background verified for your safety and peace of mind.',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF4B5563),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Map<String, dynamic> service;
  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        int initialCategory = 0;
        if (service['name'] == 'Plumbing Service') initialCategory = 1;
        else if (service['name'] == 'Electrical Service') initialCategory = 2;
        else if (service['name'] == 'Carpentry Service') initialCategory = 3;
        else if (service['name'] == 'Painting Service') initialCategory = 4;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ManualBookingScreen(initialCategory: initialCategory),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: service['bg'] as Color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(service['icon'] as IconData,
                color: service['iconColor'] as Color, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  service['name'] as String,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  service['desc'] as String,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: Color(0xFFF59E0B), size: 14),
                    const SizedBox(width: 3),
                    Text(
                      '${service['rating']} (${service['reviews']})',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Starts at',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              Text(
                service['price'] as String,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              const Icon(Icons.chevron_right_rounded,
                  size: 18, color: Color(0xFF3812A6)),
            ],
          ),
        ],
      ),
    ),
    );
  }
}
