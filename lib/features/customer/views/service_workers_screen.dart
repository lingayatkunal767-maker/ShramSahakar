import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_details_screen.dart'; // We'll link to the existing profile or build the new one next

class ServiceWorkersScreen extends StatefulWidget {
  final String serviceTitle;
  final String serviceSubtitle;

  const ServiceWorkersScreen({
    super.key,
    required this.serviceTitle,
    required this.serviceSubtitle,
  });

  @override
  State<ServiceWorkersScreen> createState() => _ServiceWorkersScreenState();
}

class _ServiceWorkersScreenState extends State<ServiceWorkersScreen> {
  int _selectedFilter = 0; // 0: All, 1: Available, 2: Top Rated

  final List<Map<String, dynamic>> _workers = [
    {
      'name': 'Ramesh Kumar',
      'rating': '4.8',
      'jobs': '124',
      'distance': '2.4 km',
      'isVerified': true,
      'isAvailable': true,
      'price': '₹450 - ₹800',
      'image': 'https://i.pravatar.cc/150?img=11', // Placeholder avatar
    },
    {
      'name': 'Suresh Patil',
      'rating': '4.7',
      'jobs': '98',
      'distance': '3.1 km',
      'isVerified': true,
      'isAvailable': true,
      'price': '₹400 - ₹750',
      'image': 'https://i.pravatar.cc/150?img=12',
    },
    {
      'name': 'Imran Shaikh',
      'rating': '4.6',
      'jobs': '76',
      'distance': '4.2 km',
      'isVerified': true,
      'isAvailable': true,
      'price': '₹500 - ₹900',
      'image': 'https://i.pravatar.cc/150?img=13',
    },
    {
      'name': 'Vikram Jadhav',
      'rating': '4.5',
      'jobs': '64',
      'distance': '5.6 km',
      'isVerified': true,
      'isAvailable': true,
      'price': '₹450 - ₹850',
      'image': 'https://i.pravatar.cc/150?img=14',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Determine the lowercase singular name for the subheader (e.g. "Plumbing" -> "plumber")
    String workerType = widget.serviceTitle.toLowerCase().replaceAll('ing', 'er');
    if (widget.serviceTitle.toLowerCase() == 'plumbing') workerType = 'plumber';
    if (widget.serviceTitle.toLowerCase() == 'electrical') workerType = 'electrician';
    if (widget.serviceTitle.toLowerCase() == 'carpentry') workerType = 'carpenter';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.serviceTitle} Service',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Subheader row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Find the best $workerType near you',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: Color(0xFF4B2183)),
                      const SizedBox(width: 4),
                      Text(
                        'Pune, MH',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF4B2183),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.tune_rounded, size: 16, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
          
          // Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              children: [
                _buildFilterChip(0, 'All'),
                const SizedBox(width: 12),
                _buildFilterChip(1, 'Available'),
                const SizedBox(width: 12),
                _buildFilterChip(2, 'Top Rated'),
              ],
            ),
          ),

          // Divider
          Divider(color: Colors.grey.shade200, height: 1),

          // Worker List
          Expanded(
            child: ListView.separated(
              itemCount: _workers.length,
              separatorBuilder: (context, index) => Divider(color: Colors.grey.shade200, height: 1, indent: 80),
              itemBuilder: (context, index) {
                final worker = _workers[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkerDetailsScreen(worker: worker),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Avatar
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage: NetworkImage(worker['image']),
                              ),
                              const SizedBox(width: 16),
                              
                              // Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Name
                                    Text(
                                      worker['name'],
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: const Color(0xFF1E293B),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    
                                    // Rating
                                    Row(
                                      children: [
                                        const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 16),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${worker['rating']} ',
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                            color: const Color(0xFF1E293B),
                                          ),
                                        ),
                                        Text(
                                          '(${worker['jobs']} jobs)',
                                          style: GoogleFonts.inter(
                                            fontSize: 12,
                                            color: const Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    
                                    // Badges & Distance
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          worker['distance'],
                                          style: GoogleFonts.inter(
                                            fontSize: 12,
                                            color: const Color(0xFF64748B),
                                          ),
                                        ),
                                        if (worker['isVerified'])
                                          _buildBadge('Verified', const Color(0xFFDCFCE7), const Color(0xFF16A34A)),
                                        if (worker['isAvailable'])
                                          _buildBadge('Available Now', const Color(0xFFDCFCE7), const Color(0xFF16A34A)),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    
                                    // Price
                                    Text(
                                      '${worker['price']} / job',
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: const Color(0xFF1E293B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Chevron centered vertically
                        const SizedBox(width: 8),
                        Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(int index, String label) {
    final isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4B2183) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
