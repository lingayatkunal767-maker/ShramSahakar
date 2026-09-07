import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'emergency_worker_assigned_screen.dart';

class EmergencyFindingWorkersScreen extends StatefulWidget {
  final String serviceName;
  final String problemDescription;

  const EmergencyFindingWorkersScreen({
    super.key,
    required this.serviceName,
    required this.problemDescription,
  });

  @override
  State<EmergencyFindingWorkersScreen> createState() => _EmergencyFindingWorkersScreenState();
}

class _EmergencyFindingWorkersScreenState extends State<EmergencyFindingWorkersScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: false);

    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeOut,
      ),
    );

    // Mock delay before transitioning to Worker Assigned screen
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EmergencyWorkerAssignedScreen(
              serviceName: widget.serviceName,
              problemDescription: widget.problemDescription,
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeaderGraphic(),
            const SizedBox(height: 24),
            _buildStepper(),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildSmartMatchingCard()),
                const SizedBox(width: 12),
                Expanded(child: _buildRequestDetailsCard()),
              ],
            ),
            const SizedBox(height: 24),
            _buildWarningBanner(),
            const SizedBox(height: 24),
            _buildCancelButton(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4C1D95)),
        onPressed: () => Navigator.pop(context),
      ),
      toolbarHeight: 90,
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Finding\nAvailable\nWorkers',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF4C1D95),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Please wait while we find\nthe nearest available\nworker for you.',
            style: GoogleFonts.inter(
              fontSize: 10,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
      actions: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 12.0),
                      child: Icon(Icons.notifications_none, color: Color(0xFF4C1D95), size: 28),
                    ),
                    Positioned(
                      right: 10,
                      top: 0,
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
                                'Pune, Maharash',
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
            ),
          ],
        )
      ],
    );
  }

  Widget _buildHeaderGraphic() {
    return Column(
      children: [
        Text(
          'Finding the Best Worker for You',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF4C1D95),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'We are automatically checking nearby workers who can\nrespond to your emergency.',
          style: GoogleFonts.inter(
            fontSize: 11,
            color: const Color(0xFF6B7280),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Pulse rings
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      _buildRing(150 + (50 * _pulseAnimation.value), 0.1 - (0.1 * _pulseAnimation.value)),
                      _buildRing(100 + (50 * _pulseAnimation.value), 0.2 - (0.1 * _pulseAnimation.value)),
                      _buildRing(50 + (50 * _pulseAnimation.value), 0.4 - (0.2 * _pulseAnimation.value)),
                    ],
                  );
                },
              ),
              // Cross lines
              Transform.rotate(
                angle: math.pi / 4,
                child: Container(
                  width: 220,
                  height: 1,
                  color: const Color(0xFFEDE9FE),
                ),
              ),
              Transform.rotate(
                angle: -math.pi / 4,
                child: Container(
                  width: 220,
                  height: 1,
                  color: const Color(0xFFEDE9FE),
                ),
              ),
              
              // Center Location Pin
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF4C1D95),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
                  ],
                ),
                child: const Icon(Icons.location_on, color: Colors.white, size: 24),
              ),

              // Worker Nodes
              Positioned(
                top: 10, left: 20,
                child: _buildWorkerNode(Icons.person, 'Scanning nearby\nworkers...', true),
              ),
              Positioned(
                top: 10, right: 20,
                child: _buildWorkerNode(Icons.person_search, 'Checking\navailability...', false),
              ),
              Positioned(
                bottom: 10, left: 20,
                child: _buildWorkerNode(Icons.handshake, 'Matching skills &\nlocation...', false),
              ),
              Positioned(
                bottom: 10, right: 20,
                child: _buildWorkerNode(Icons.send, 'Sending request\nto eligible\nworkers...', false),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRing(double size, double opacity) {
    if (opacity < 0) opacity = 0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF8B5CF6).withValues(alpha: opacity), width: 2),
        color: const Color(0xFFDDD6FE).withValues(alpha: opacity * 0.5),
      ),
    );
  }

  Widget _buildWorkerNode(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFF3E8FF) : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: isActive ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB), width: 2),
          ),
          child: Icon(icon, size: 16, color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF9CA3AF)),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 8,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E8FF), width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildStepItem('Getting your\nlocation', 0)),
          Expanded(child: _buildStepItem('Searching for\navailable\nworkers', 1)),
          Expanded(child: _buildStepItem('Checking skills\nand proximity', 2)),
          Expanded(child: _buildStepItem('Sending\nrequest to\neligible workers', 3)),
        ],
      ),
    );
  }

  Widget _buildStepItem(String title, int index) {
    int currentIndex = 1; // "Searching for available workers"
    bool isCompleted = index < currentIndex;
    bool isActive = index == currentIndex;

    Color color = isCompleted ? const Color(0xFF4C1D95) : (isActive ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB));
    
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Connecting line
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
            // Node
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? color : (isActive ? Colors.white : Colors.white),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: isActive ? 4 : 2),
              ),
              child: isCompleted 
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : (isActive ? Center(child: Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle))) : null),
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
      ],
    );
  }

  Widget _buildSmartMatchingCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.people, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Smart Emergency\nMatching',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildCheckItem('Currently available'),
          const SizedBox(height: 8),
          _buildCheckItem('Not working on another\njob'),
          const SizedBox(height: 8),
          _buildCheckItem('Required service skill'),
          const SizedBox(height: 8),
          _buildCheckItem('Near your location'),
          const SizedBox(height: 12),
          Text(
            'We prioritize workers who are\nclosest and available right now.',
            style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFF9CA3AF)),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(Icons.check, color: Color(0xFF4C1D95), size: 14),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563)),
          ),
        ),
      ],
    );
  }

  Widget _buildRequestDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E8FF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.description_outlined, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Text(
                'Request Details',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4C1D95),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Service', widget.serviceName, isBold: true),
          const SizedBox(height: 12),
          _buildDetailRow('Problem', widget.problemDescription, isBold: true),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text('Request Type', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text('Emergency', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFFDC2626), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildDetailRow('Visiting Fee', '₹ 0', isBold: true),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('Status', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                ),
                Row(
                  children: [
                    const SizedBox(
                      width: 12, height: 12,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF4C1D95)),
                    ),
                    const SizedBox(width: 4),
                    Text('Finding\nworkers...', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF4C1D95))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
        ),
        const SizedBox(width: 4),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: const Color(0xFF111827),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWarningBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.hourglass_empty, color: Color(0xFF4C1D95), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Please keep this screen open.',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your request will be sent to multiple eligible nearby workers. The first worker to accept will be assigned to you.',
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

  Widget _buildCancelButton() {
    return OutlinedButton(
      onPressed: () {
        Navigator.pop(context); // Go back
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: const BorderSide(color: Color(0xFF4C1D95), width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        'Cancel Emergency Request',
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF4C1D95),
        ),
      ),
    );
  }
}
