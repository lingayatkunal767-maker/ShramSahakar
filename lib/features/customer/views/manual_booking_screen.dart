import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'manual_worker_profile_screen.dart';

class ManualBookingScreen extends StatefulWidget {
  final int initialCategory;
  const ManualBookingScreen({super.key, this.initialCategory = 0});

  @override
  State<ManualBookingScreen> createState() => _ManualBookingScreenState();
}

class _ManualBookingScreenState extends State<ManualBookingScreen> {
  late int _selectedCategory;
  String _sortBy = 'Rating';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.grid_view_rounded, 'label': 'All'},
    {'icon': Icons.plumbing_rounded, 'label': 'Plumber'},
    {'icon': Icons.bolt_rounded, 'label': 'Electrician'},
    {'icon': Icons.handyman_rounded, 'label': 'Carpenter'},
    {'icon': Icons.format_paint_rounded, 'label': 'Painter'},
    {'icon': Icons.ac_unit_rounded, 'label': 'AC Repair'},
    {'icon': Icons.cleaning_services_rounded, 'label': 'Cleaning'},
    {'icon': Icons.more_horiz_rounded, 'label': 'More'},
  ];

  final List<Map<String, dynamic>> _allWorkers = [
    // Plumbers
    {
      'name': 'Ramesh Patil', 'category': 'Plumber', 'initials': 'RP', 'color': Color(0xFF3B0764),
      'rating': 4.8, 'reviews': 128, 'jobs': 320, 'experience': '7 years',
      'visitCharge': 100, 'serviceCharge': 400, 'distance': '2.4 km',
      'society': 'Shivshakti Kamgar Seva Society', 'available': true, 'verified': true,
      'skills': ['Pipe Repair', 'Leakage Fix', 'Tap Installation'],
    },
    {
      'name': 'Suresh Kumar', 'category': 'Plumber', 'initials': 'SK', 'color': Color(0xFF1E40AF),
      'rating': 4.6, 'reviews': 98, 'jobs': 210, 'experience': '5 years',
      'visitCharge': 100, 'serviceCharge': 350, 'distance': '3.1 km',
      'society': 'Pune Workers Cooperative', 'available': true, 'verified': true,
      'skills': ['Drainage', 'Bathroom Fitting', 'Water Heater'],
    },
    {
      'name': 'Anil Sharma', 'category': 'Plumber', 'initials': 'AS', 'color': Color(0xFF0D4F8A),
      'rating': 4.3, 'reviews': 65, 'jobs': 120, 'experience': '3 years',
      'visitCharge': 100, 'serviceCharge': 300, 'distance': '5.0 km',
      'society': 'Maharashtra Seva Mandal', 'available': false, 'verified': true,
      'skills': ['Pipe Installation', 'Leakage Fix'],
    },
    // Electricians
    {
      'name': 'Vikram Singh', 'category': 'Electrician', 'initials': 'VS', 'color': Color(0xFF92400E),
      'rating': 4.7, 'reviews': 142, 'jobs': 280, 'experience': '8 years',
      'visitCharge': 100, 'serviceCharge': 450, 'distance': '1.8 km',
      'society': 'Shivshakti Kamgar Seva Society', 'available': true, 'verified': true,
      'skills': ['Wiring', 'Fan Installation', 'Switch Board'],
    },
    {
      'name': 'Manoj Patel', 'category': 'Electrician', 'initials': 'MP', 'color': Color(0xFF713F12),
      'rating': 4.5, 'reviews': 88, 'jobs': 190, 'experience': '6 years',
      'visitCharge': 100, 'serviceCharge': 400, 'distance': '4.0 km',
      'society': 'Nashik Workers Union', 'available': true, 'verified': false,
      'skills': ['AC Wiring', 'MCB Repair', 'Light Installation'],
    },
    // Carpenters
    {
      'name': 'Deepak Nair', 'category': 'Carpenter', 'initials': 'DN', 'color': Color(0xFF166534),
      'rating': 4.9, 'reviews': 200, 'jobs': 410, 'experience': '12 years',
      'visitCharge': 100, 'serviceCharge': 500, 'distance': '2.2 km',
      'society': 'Shivshakti Kamgar Seva Society', 'available': true, 'verified': true,
      'skills': ['Furniture Repair', 'Door Fitting', 'Wood Polish'],
    },
    {
      'name': 'Rohit Desai', 'category': 'Carpenter', 'initials': 'RD', 'color': Color(0xFF065F46),
      'rating': 4.4, 'reviews': 77, 'jobs': 155, 'experience': '4 years',
      'visitCharge': 100, 'serviceCharge': 380, 'distance': '6.5 km',
      'society': 'Pune Karigar Mandal', 'available': true, 'verified': false,
      'skills': ['Cupboard Fix', 'Window Repair'],
    },
    // Painters
    {
      'name': 'Rajan Gupta', 'category': 'Painter', 'initials': 'RG', 'color': Color(0xFF991B1B),
      'rating': 4.6, 'reviews': 115, 'jobs': 245, 'experience': '9 years',
      'visitCharge': 100, 'serviceCharge': 420, 'distance': '3.5 km',
      'society': 'Maharashtra Painters Association', 'available': true, 'verified': true,
      'skills': ['Wall Painting', 'Polish', 'Texture Work'],
    },
    // AC Repair
    {
      'name': 'Santosh More', 'category': 'AC Repair', 'initials': 'SM', 'color': Color(0xFF1D4ED8),
      'rating': 4.5, 'reviews': 93, 'jobs': 180, 'experience': '6 years',
      'visitCharge': 100, 'serviceCharge': 500, 'distance': '4.8 km',
      'society': 'Cooling Tech Workers', 'available': true, 'verified': true,
      'skills': ['AC Service', 'Gas Refill', 'AC Installation'],
    },
    // Cleaning
    {
      'name': 'Priya Jadhav', 'category': 'Cleaning', 'initials': 'PJ', 'color': Color(0xFF6D28D9),
      'rating': 4.7, 'reviews': 160, 'jobs': 350, 'experience': '5 years',
      'visitCharge': 100, 'serviceCharge': 300, 'distance': '2.0 km',
      'society': 'Clean Home Services', 'available': true, 'verified': true,
      'skills': ['Deep Cleaning', 'Sofa Cleaning', 'Kitchen Cleaning'],
    },
  ];

  List<Map<String, dynamic>> get _filteredWorkers {
    List<Map<String, dynamic>> list = _selectedCategory == 0
        ? _allWorkers
        : _allWorkers.where((w) => w['category'] == _categories[_selectedCategory]['label']).toList();

    if (_sortBy == 'Rating') {
      list.sort((a, b) => (b['rating'] as double).compareTo(a['rating'] as double));
    } else if (_sortBy == 'Distance') {
      list.sort((a, b) {
        final da = double.tryParse((a['distance'] as String).replaceAll(' km', '')) ?? 99;
        final db = double.tryParse((b['distance'] as String).replaceAll(' km', '')) ?? 99;
        return da.compareTo(db);
      });
    } else if (_sortBy == 'Price') {
      list.sort((a, b) => (a['serviceCharge'] as int).compareTo(b['serviceCharge'] as int));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final workers = _filteredWorkers;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            _buildCategoryBar(),
            _buildFilterSortBar(),
            Expanded(
              child: workers.isEmpty
                  ? _buildEmpty()
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: workers.length,
                      itemBuilder: (ctx, i) => _buildWorkerCard(context, workers[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_rounded, size: 24, color: Color(0xFF111827)),
        ),
        Expanded(
          child: Text(
            _selectedCategory == 0 ? 'All Workers' : _categories[_selectedCategory]['label'] as String,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF111827)),
          ),
        ),
        const Icon(Icons.search_rounded, size: 24, color: Color(0xFF3812A6)),
      ]),
    );
  }

  Widget _buildCategoryBar() {
    return Container(
      color: Colors.white,
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: _categories.length,
        itemBuilder: (ctx, i) {
          final isSelected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(_categories[i]['icon'] as IconData, size: 20, color: isSelected ? Colors.white : const Color(0xFF4B5563)),
                  const SizedBox(height: 4),
                  Text(
                    _categories[i]['label'] as String,
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : const Color(0xFF4B5563)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterSortBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Row(children: [
        Text('${_filteredWorkers.length} workers found', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
        const Spacer(),
        const Icon(Icons.sort, size: 16, color: Color(0xFF4B5563)),
        const SizedBox(width: 4),
        DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _sortBy,
            isDense: true,
            style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B2183), fontWeight: FontWeight.w600),
            items: ['Rating', 'Distance', 'Price'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => _sortBy = v!),
          ),
        ),
      ]),
    );
  }

  Widget _buildWorkerCard(BuildContext context, Map<String, dynamic> worker) {
    final isAvailable = worker['available'] as bool;
    final isVerified = worker['verified'] as bool;

    return GestureDetector(
      onTap: isAvailable
          ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => ManualWorkerProfileScreen(worker: worker)))
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isAvailable ? const Color(0xFFE5E7EB) : const Color(0xFFF3F4F6)),
          boxShadow: isAvailable ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))] : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: (worker['color'] as Color).withOpacity(0.15),
                      child: Text(worker['initials'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: worker['color'] as Color)),
                    ),
                    if (isAvailable)
                      Positioned(
                        bottom: 0, right: 0,
                        child: Container(
                          width: 12, height: 12,
                          decoration: BoxDecoration(color: const Color(0xFF16A34A), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(child: Text(worker['name'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827)))),
                        if (!isAvailable)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(6)),
                            child: Text('Unavailable', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF))),
                          ),
                      ]),
                      Text(worker['category'] as String, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.star, color: Color(0xFFF59E0B), size: 13),
                        const SizedBox(width: 3),
                        Text('${worker['rating']}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                        const SizedBox(width: 4),
                        Text('(${worker['reviews']} reviews)', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                        const Spacer(),
                        const Icon(Icons.location_on_outlined, size: 12, color: Color(0xFF6B7280)),
                        Text(worker['distance'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Society + verified
            Row(children: [
              if (isVerified) ...[
                const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
                const SizedBox(width: 4),
              ],
              Expanded(child: Text(worker['society'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)), overflow: TextOverflow.ellipsis)),
              Text('${worker['experience']} exp.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
            ]),
            const SizedBox(height: 10),

            // Skills
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: (worker['skills'] as List<String>).map((skill) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(12)),
                child: Text(skill, style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF4B5563))),
              )).toList(),
            ),
            const SizedBox(height: 12),

            // Charges
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE5E7EB))),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Visiting Charge', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                  Text('₹${worker['visitCharge']}', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
                ])),
                Container(width: 1, height: 32, color: const Color(0xFFE5E7EB)),
                Expanded(child: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Service Charge', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                    Text('₹${worker['serviceCharge']}', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                  ]),
                )),
                if (isAvailable)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: const Color(0xFF4B2183), borderRadius: BorderRadius.circular(8)),
                    child: Text('Book', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.search_off_rounded, size: 60, color: Color(0xFFD1D5DB)),
      const SizedBox(height: 12),
      Text('No workers found', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
      Text('Try selecting a different category.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF9CA3AF))),
    ]));
  }
}
