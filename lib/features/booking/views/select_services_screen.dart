import 'package:flutter/material.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'package:google_fonts/google_fonts.dart';

// Import next screen, we can route to Review or Date/Time screen later.
// For now, we will show a placeholder or route to review.
import 'describe_work_screen.dart';

class SelectServicesScreen extends StatefulWidget {
  final String societyName;
  const SelectServicesScreen({super.key, required this.societyName});

  @override
  State<SelectServicesScreen> createState() => _SelectServicesScreenState();
}

class _SelectServicesScreenState extends State<SelectServicesScreen> {
  final Map<String, bool> _selectedServices = {
    'Plumbing': true,
    'Electrician': true,
    'Carpenter': true,
    'Painter': true,
    'Mason': false,
    'Water-related Work': false,
    'Gardener': false,
    'Other': false,
  };

  final Map<String, Map<String, dynamic>> _serviceDetails = {
    'Plumbing': {
      'desc': 'Pipe fitting, repair, installation and water supply',
      'icon': Icons.plumbing,
    },
    'Electrician': {
      'desc': 'Wiring, repair, installation and electrical work',
      'icon': Icons.electric_bolt,
    },
    'Carpenter': {
      'desc': 'Wood work, furniture, doors and windows',
      'icon': Icons.handyman,
    },
    'Painter': {
      'desc': 'Wall painting, finishing and polishing',
      'icon': Icons.format_paint,
    },
    'Mason': {
      'desc': 'Brick work, plaster and construction',
      'icon': Icons.architecture,
    },
    'Water-related Work': {
      'desc': 'Water tank, leakage, drainage and pipeline work',
      'icon': Icons.water_drop,
    },
    'Gardener': {
      'desc': 'Garden cleaning, plant care and landscaping',
      'icon': Icons.yard,
    },
    'Other': {
      'desc': 'Other general services',
      'icon': Icons.more_horiz,
    },
  };

  String _workerArrangement = 'I_WILL_SELECT'; // or 'SECRETARY_WILL_ASSIGN'

  final Map<String, int> _workerCounts = {
    'Plumbing': 5,
    'Electrician': 10,
    'Carpenter': 3,
    'Painter': 4,
  };

  void _toggleService(String service) {
    setState(() {
      _selectedServices[service] = !_selectedServices[service]!;
      if (_selectedServices[service]!) {
        _workerCounts[service] = 1; // Default to 1 when selected
      } else {
        _workerCounts.remove(service);
      }
    });
  }

  void _updateWorkerCount(String service, int change) {
    setState(() {
      int current = _workerCounts[service] ?? 1;
      int newValue = current + change;
      if (newValue >= 1) {
        _workerCounts[service] = newValue;
      }
    });
  }

  int get _totalWorkers {
    return _workerCounts.values.fold(0, (sum, count) => sum + count);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = languageProvider.customerStrings;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: _buildAppBar(),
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
                _buildSectionTitle(s.requiredServices,
                    s.requiredServicesSubtitle),
                const SizedBox(height: 16),
                _buildServicesGrid(s),
                const SizedBox(height: 32),
                _buildSectionTitle(s.whoWillArrangeWorkers),
                const SizedBox(height: 16),
                _buildWorkerArrangementOptions(s),
                if (_workerArrangement == 'I_WILL_SELECT' &&
                    _workerCounts.isNotEmpty) ...[
                  const SizedBox(height: 32),
                  _buildSectionTitle(s.selectWorkerCountTitle,
                      s.selectWorkerCountSubtitle),
                  const SizedBox(height: 16),
                  _buildWorkerCountList(s),
                  const SizedBox(height: 16),
                  _buildTotalWorkers(s),
                  const SizedBox(height: 16),
                  _buildInfoCard(s),
                ],
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DescribeWorkScreen(
                            societyName: widget.societyName,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1C003D), // Deep Purple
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
                          s.continueText,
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

  PreferredSizeWidget _buildAppBar() {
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

  Widget _buildHeader(CustomerStrings s) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.chooseServicesForBulkOrderTitle,
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1C003D),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.chooseServicesForBulkOrderDesc,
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
              Icons.home_repair_service,
              size: 36,
              color: Color(0xFF1C003D),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, [String? subtitle]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF6B7280),
            ),
          ),
        ]
      ],
    );
  }

  Widget _buildServicesGrid(CustomerStrings s) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: _selectedServices.length,
      itemBuilder: (context, index) {
        String service = _selectedServices.keys.elementAt(index);
        bool isSelected = _selectedServices[service]!;
        Map<String, dynamic> details = _serviceDetails[service]!;

        return GestureDetector(
          onTap: () => _toggleService(service),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF1C003D)
                    : const Color(0xFFE5E7EB),
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFF3E8FF)
                            : const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        details['icon'],
                        color: const Color(0xFF1C003D),
                        size: 20,
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color:
                            isSelected ? const Color(0xFF1C003D) : Colors.white,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF1C003D)
                              : const Color(0xFFD1D5DB),
                        ),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check,
                              size: 14, color: Colors.white)
                          : null,
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  s.getServiceName(service),
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.getServiceDesc(service),
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF6B7280),
                    height: 1.3,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWorkerArrangementOptions(CustomerStrings s) {
    return Row(
      children: [
        Expanded(
          child: _buildArrangementCard(
            'I_WILL_SELECT',
            Icons.person,
            s.iWillSelectWorkers,
            s.iWillSelectWorkersDesc,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildArrangementCard(
            'SECRETARY_WILL_ASSIGN',
            Icons.people,
            s.secretaryWillAssign,
            s.secretaryWillAssignDesc,
          ),
        ),
      ],
    );
  }

  Widget _buildArrangementCard(
      String value, IconData icon, String title, String desc) {
    bool isSelected = _workerArrangement == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _workerArrangement = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF1C003D) : const Color(0xFFE5E7EB),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1C003D)
                        : const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected ? Colors.white : const Color(0xFF1C003D),
                    size: 20,
                  ),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF1C003D)
                          : const Color(0xFFD1D5DB),
                      width: isSelected ? 5 : 1, // Creates radio button effect
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: const Color(0xFF6B7280),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkerCountList(CustomerStrings s) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: _workerCounts.keys.map((service) {
          int count = _workerCounts[service]!;
          IconData icon = _serviceDetails[service]!['icon'];
          bool isLast = service == _workerCounts.keys.last;

          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E8FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        icon,
                        size: 16,
                        color: const Color(0xFF1C003D),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        s.getServiceName(service),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                    _buildCounterButton(
                        Icons.remove, () => _updateWorkerCount(service, -1)),
                    SizedBox(
                      width: 40,
                      child: Text(
                        '$count',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                    _buildCounterButton(
                        Icons.add, () => _updateWorkerCount(service, 1)),
                  ],
                ),
              ),
              if (!isLast) const Divider(height: 1, color: Color(0xFFE5E7EB)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: const Color(0xFF1C003D),
        ),
      ),
    );
  }

  Widget _buildTotalWorkers(CustomerStrings s) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          s.totalWorkers,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
          ),
        ),
        Text(
          s.workersCount(_totalWorkers.toString()),
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1C003D),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F5FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9D5FF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: Color(0xFF1C003D),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              s.workerCountHelpsSociety,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF4B5563),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
