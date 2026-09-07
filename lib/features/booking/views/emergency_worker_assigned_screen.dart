import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'emergency_work_in_progress_screen.dart';

class EmergencyWorkerAssignedScreen extends StatefulWidget {
  final String serviceName;
  final String problemDescription;

  const EmergencyWorkerAssignedScreen({
    super.key,
    required this.serviceName,
    required this.problemDescription,
  });

  @override
  State<EmergencyWorkerAssignedScreen> createState() => _EmergencyWorkerAssignedScreenState();
}

class _EmergencyWorkerAssignedScreenState extends State<EmergencyWorkerAssignedScreen> {
  
  @override
  void initState() {
    super.initState();
    // Mock delay before transitioning to Work In Progress screen
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EmergencyWorkInProgressScreen(
              serviceName: widget.serviceName,
              problemDescription: widget.problemDescription,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSuccessBanner(),
            const SizedBox(height: 16),
            _buildWorkerProfileCard(),
            const SizedBox(height: 16),
            _buildNoVisitingFeeBanner(),
            const SizedBox(height: 16),
            _buildJourneyTrackerCard(),
            const SizedBox(height: 16),
            _buildRequestDetailsCard(),
            const SizedBox(height: 16),
            _buildSafeHandsBanner(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4C1D95)),
        onPressed: () {
          // Go back to the very beginning (Home) because request is done
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
      toolbarHeight: 70,
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Worker Assigned',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF4C1D95),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'A worker has accepted your\nemergency request.',
            style: GoogleFonts.inter(
              fontSize: 10,
              color: const Color(0xFF6B7280),
              height: 1.1,
            ),
          ),
        ],
      ),
      actions: [
        Stack(
          alignment: Alignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.only(right: 12.0),
              child: Icon(Icons.notifications_none, color: Color(0xFF4C1D95), size: 28),
            ),
            Positioned(
              right: 10,
              top: 15,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color(0xFFE11D48),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '2',
                  style: GoogleFonts.inter(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: const Color(0xFFEDE9FE),
                child: Text(
                  'R',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF4C1D95),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rahul Sharma',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Color(0xFF4C1D95), size: 10),
                      Text(
                        'Pune, Maharashtra',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5), // Light green
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD1FAE5)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFF10B981),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Worker Assigned!',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF065F46),
                  ),
                ),
                Text(
                  'An available worker has accepted\nyour emergency request.',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: const Color(0xFF047857),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              const Icon(Icons.construction, color: Color(0xFF4C1D95), size: 20),
              const SizedBox(height: 4),
              Text(
                'Help is on the way!',
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4C1D95),
                ),
              ),
              Text(
                'Quick • Reliable • Nearby',
                style: GoogleFonts.inter(
                  fontSize: 7,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFFE5E7EB),
                    child: Icon(Icons.person, color: Color(0xFF9CA3AF), size: 36),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF10B981)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Available',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amit Patil',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF4C1D95),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '4.8',
                            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '(120 reviews)',
                            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.build, color: Color(0xFF6B7280), size: 12),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            widget.serviceName,
                            style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.assignment_turned_in, color: Color(0xFF6B7280), size: 12),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '250+ jobs completed',
                            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 12),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Accepted your\nemergency request',
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF065F46),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xFFE5E7EB), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3E8FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.location_on, color: Color(0xFF4C1D95), size: 16),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('2.3 km', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Away from you', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF6B7280))),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3E8FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.access_time, color: Color(0xFF4C1D95), size: 16),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('~15 min', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Estimated arrival', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF6B7280))),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.call, color: Color(0xFF4C1D95), size: 18),
                  label: Text('Call', style: GoogleFonts.inter(color: const Color(0xFF4C1D95), fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF4C1D95)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat, color: Colors.white, size: 18),
                  label: Text('Chat', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4C1D95),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoVisitingFeeBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF), // Light purple
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFFD8B4FE), 
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.info, color: Color(0xFF4C1D95), size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NO VISITING FEE',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
                Text(
                  'Emergency service does not include any visiting or\ninspection fee.',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyTrackerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.local_shipping, color: Color(0xFF4C1D95), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Worker\'s Journey to Your\nLocation',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF4C1D95),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF34D399)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check, color: Color(0xFF059669), size: 12),
                    const SizedBox(width: 4),
                    Text(
                      'Worker is on the\nway',
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        color: const Color(0xFF059669),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildJourneyStepper(),
          const SizedBox(height: 16),
          // Map mock
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(12),
              image: const DecorationImage(
                image: NetworkImage('https://dummyimage.com/400x120/e5e7eb/4c1d95&text=Map+View'), // generic mock map
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Mock dotted line & markers
                Positioned(
                  bottom: 20, right: 40,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFF4C1D95), borderRadius: BorderRadius.circular(8)),
                        child: Text('Your Location', style: GoogleFonts.inter(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.home, color: Color(0xFF4C1D95), size: 16),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 20, left: 60,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                        child: Text('Amit is on the way', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF111827), fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)]),
                        child: const Icon(Icons.engineering, color: Color(0xFF4C1D95), size: 16),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 8, right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF4C1D95), size: 12),
                        const SizedBox(width: 4),
                        Text('View Live Location', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF4C1D95))),
                      ],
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

  Widget _buildJourneyStepper() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildStepItem('Request\nAccepted', '10:25 AM', 0, 1)),
        Expanded(child: _buildStepItem('Worker is on\nthe way', '10:28 AM', 1, 1)),
        Expanded(child: _buildStepItem('Arriving Soon', '', 2, 1)),
        Expanded(child: _buildStepItem('Work In\nProgress', '', 3, 1)),
      ],
    );
  }

  Widget _buildStepItem(String title, String time, int index, int currentIndex) {
    bool isCompleted = index < currentIndex;
    bool isActive = index == currentIndex;

    Color color = isCompleted ? const Color(0xFF4C1D95) : (isActive ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB));
    
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 2,
                    color: index == 0 ? Colors.transparent : (index <= currentIndex ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB)),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 2,
                    color: index == 3 ? Colors.transparent : (index < currentIndex ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB)),
                  ),
                ),
              ],
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isCompleted ? color : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: color, width: isActive ? 4 : 2),
              ),
              child: isCompleted 
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : (isActive ? Center(child: Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle))) : null),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 9,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF6B7280),
          ),
          textAlign: TextAlign.center,
        ),
        if (time.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            time,
            style: GoogleFonts.inter(fontSize: 8, color: const Color(0xFF9CA3AF)),
          ),
        ]
      ],
    );
  }

  Widget _buildRequestDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E8FF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.description_outlined, color: Color(0xFF4C1D95), size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Request Details',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF4C1D95),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'View Details',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF4C1D95),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward, color: Color(0xFF4C1D95), size: 14),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Service Type', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                    const SizedBox(height: 4),
                    Text(widget.serviceName, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
                    const SizedBox(height: 16),
                    Text('Problem', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                    const SizedBox(height: 4),
                    Text(widget.problemDescription, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF111827))),
                    const SizedBox(height: 16),
                    Text('Request Type', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text('Emergency', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFFDC2626), fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 16),
                    Text('Visiting Fee', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                    const SizedBox(height: 4),
                    Text('₹ 0', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
                  ],
                ),
              ),
              Container(width: 1, height: 180, color: const Color(0xFFE5E7EB), margin: const EdgeInsets.symmetric(horizontal: 16)),
              // Right Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.access_time, color: Color(0xFF6B7280), size: 14),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Requested At', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                              const SizedBox(height: 2),
                              Text('25 May 2025, 10:24\nAM', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF6B7280), size: 14),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Your Location', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                              const SizedBox(height: 2),
                              Text('Pune, Maharashtra', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.description, color: Color(0xFF6B7280), size: 14),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Note', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                              const SizedBox(height: 2),
                              Text('No visiting fee for emergency service.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                            ],
                          ),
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
    );
  }

  Widget _buildSafeHandsBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF4C1D95),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.verified_user, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You are in safe hands!',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
                Text(
                  'Our workers are verified, skilled and from trusted cooperative societies.',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: const Color(0xFF4B5563),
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
