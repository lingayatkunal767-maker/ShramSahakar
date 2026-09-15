import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';

import 'service_workers_screen.dart';

class SelectServiceScreen extends StatefulWidget {
  const SelectServiceScreen({super.key});

  @override
  State<SelectServiceScreen> createState() => _SelectServiceScreenState();
}

class _SelectServiceScreenState extends State<SelectServiceScreen> {
  final List<Map<String, dynamic>> _services = [
    {
      'title': 'Plumbing',
      'subtitle': 'Fix leaks, installation, repair',
      'icon': Icons.plumbing_rounded,
      'bg': const Color(0xFFF3E8FF),
      'color': const Color(0xFF7E22CE),
    },
    {
      'title': 'Electrical',
      'subtitle': 'Wiring, installation, repair',
      'icon': Icons.electric_bolt_rounded,
      'bg': const Color(0xFFE0F2FE),
      'color': const Color(0xFF0284C7),
    },
    {
      'title': 'Carpentry',
      'subtitle': 'Furniture, doors, woodwork',
      'icon': Icons.handyman_rounded,
      'bg': const Color(0xFFF1F5F9),
      'color': const Color(0xFF475569),
    },
    {
      'title': 'Painter',
      'subtitle': 'Interior & exterior painting',
      'icon': Icons.format_paint_rounded,
      'bg': const Color(0xFFFEF9C3),
      'color': const Color(0xFFA16207),
    },
    {
      'title': 'Cleaner',
      'subtitle': 'Home & office cleaning',
      'icon': Icons.cleaning_services_rounded,
      'bg': const Color(0xFFCCFBF1),
      'color': const Color(0xFF0F766E),
    },
    {
      'title': 'Domestic Helper',
      'subtitle': 'Household assistance',
      'icon': Icons.person_4_rounded,
      'bg': const Color(0xFFF3E8FF),
      'color': const Color(0xFF7E22CE),
    },
    {
      'title': 'Caregiver',
      'subtitle': 'Elderly & patient care',
      'icon': Icons.favorite_rounded,
      'bg': const Color(0xFFF3E8FF),
      'color': const Color(0xFF7E22CE),
    },
    {
      'title': 'Driver',
      'subtitle': 'Personal & local driver',
      'icon': Icons.directions_car_rounded,
      'bg': const Color(0xFFE0F2FE),
      'color': const Color(0xFF0284C7),
    },
    {
      'title': 'Gardener',
      'subtitle': 'Plantation & landscaping',
      'icon': Icons.yard_rounded,
      'bg': const Color(0xFFDCFCE7),
      'color': const Color(0xFF15803D),
    },
    {
      'title': 'Technician',
      'subtitle': 'Appliance & device repair',
      'icon': Icons.build_rounded,
      'bg': const Color(0xFFE0F2FE),
      'color': const Color(0xFF0284C7),
    },
  ];

  @override
  Widget build(BuildContext context) {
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
        title: Text(languageProvider.customerStrings.selectService,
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey.shade400, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for a service...',
                        hintStyle: GoogleFonts.inter(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: _services.length,
              itemBuilder: (context, index) {
                final service = _services[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ServiceWorkersScreen(
                          serviceTitle: service['title'],
                          serviceSubtitle: service['subtitle'],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: service['bg'],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            service['icon'],
                            color: service['color'],
                            size: 24,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          service['title'],
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: const Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          service['subtitle'],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF64748B),
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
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
}
