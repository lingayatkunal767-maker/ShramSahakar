import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'emergency_work_completed_screen.dart';

class EmergencyWorkInProgressScreen extends StatefulWidget {
  final String serviceName;
  final String problemDescription;

  const EmergencyWorkInProgressScreen({
    super.key,
    required this.serviceName,
    required this.problemDescription,
  });

  @override
  State<EmergencyWorkInProgressScreen> createState() => _EmergencyWorkInProgressScreenState();
}

class _EmergencyWorkInProgressScreenState extends State<EmergencyWorkInProgressScreen> {
  @override
  void initState() {
    super.initState();
    // Mock delay before transitioning to Work Completed screen
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EmergencyWorkCompletedScreen(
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
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildArrivedBanner(),
            const SizedBox(height: 16),
            _buildWorkerProfileCard(),
            const SizedBox(height: 16),
            _buildWorkStatusCard(),
            const SizedBox(height: 16),
            _buildCurrentServiceCard(),
            const SizedBox(height: 16),
            _buildWorkLocationCard(),
            const SizedBox(height: 16),
            _buildAdditionalWorkCard(),
            const SizedBox(height: 16),
            _buildSafeHandsCard(),
            const SizedBox(height: 24),
            _buildViewOrderDetailsButton(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF9FAFB),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF4C1D95)),
        onPressed: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
      toolbarHeight: 70,
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Emergency Work In Progress',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF4C1D95),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            'Your worker has arrived and is working on your emergency request.',
            style: GoogleFonts.inter(
              fontSize: 9,
              color: const Color(0xFF6B7280),
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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

  Widget _buildArrivedBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5), // Light green
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD1FAE5)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF10B981),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Worker Has Arrived',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF065F46),
                  ),
                ),
                Text(
                  'Your assigned worker has reached\nyour location and started the\nemergency work.',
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
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFD1FAE5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.engineering, color: Color(0xFF047857), size: 24),
              ),
              const SizedBox(height: 4),
              Text(
                'Emergency\nservice in\nprogress!',
                style: GoogleFonts.inter(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF047857),
                ),
                textAlign: TextAlign.center,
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3F4F6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Color(0xFF4B5563), size: 40),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                      'Working\nNow',
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF10B981),
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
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
                    color: const Color(0xFF111827),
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
                        const Icon(Icons.build, color: Color(0xFF4C1D95), size: 12),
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
          Column(
            children: [
              _buildActionBtn(Icons.call, 'Call\nWorker'),
              const SizedBox(height: 8),
              _buildActionBtn(Icons.chat, 'Chat\nWorker'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(IconData icon, String label) {
    return Container(
      width: 75,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFF4C1D95), size: 14),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF4C1D95),
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkStatusCard() {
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
            children: [
              const Icon(Icons.description_outlined, color: Color(0xFF111827), size: 18),
              const SizedBox(width: 8),
              Text(
                'Emergency Work Status',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildStatusStepper(),
        ],
      ),
    );
  }

  Widget _buildStatusStepper() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildStatusStep('Request\nAccepted', '10:26 AM', 0, 3)),
        Expanded(child: _buildStatusStep('Worker on\nthe Way', '10:28 AM', 1, 3)),
        Expanded(child: _buildStatusStep('Worker\nReached Your\nLocation', '10:42 AM', 2, 3)),
        Expanded(child: _buildStatusStep('Work In\nProgress', 'Started 10:45\nAM', 3, 3)),
        Expanded(child: _buildStatusStep('Work\nCompleted', 'Waiting', 4, 3)),
      ],
    );
  }

  Widget _buildStatusStep(String title, String time, int index, int currentIndex) {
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
                    color: index == 4 ? Colors.transparent : (index < currentIndex ? const Color(0xFF4C1D95) : const Color(0xFFE5E7EB)),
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
            fontSize: 8,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF6B7280),
          ),
          textAlign: TextAlign.center,
        ),
        if (time.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            time,
            style: GoogleFonts.inter(
              fontSize: 7, 
              color: isActive ? const Color(0xFF4C1D95) : const Color(0xFF9CA3AF),
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
        ]
      ],
    );
  }

  Widget _buildCurrentServiceCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.assignment_outlined, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Current Service',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Service Type', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF))),
          const SizedBox(height: 2),
          Text(widget.serviceName, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Text('Problem', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF))),
          const SizedBox(height: 2),
          Text(widget.problemDescription, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Request Type', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF))),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFECACA)),
                ),
                child: Text('Emergency', style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFFDC2626), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Visiting Fee', style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF9CA3AF))),
              ),
              Text('₹ 0', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info, color: Color(0xFF4C1D95), size: 14),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('NO VISITING /\nINSPECTION FEE', style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.bold, color: const Color(0xFF4C1D95))),
                      const SizedBox(height: 2),
                      Text('Emergency service does not include a visiting or inspection fee.', style: GoogleFonts.inter(fontSize: 7, color: const Color(0xFF6B7280))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkLocationCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Work Location',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Your current service location',
            style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 12),
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Mock Map Background
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://dummyimage.com/200x200/e5e7eb/4c1d95&text=Map+View',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(color: const Color(0xFFE5E7EB)),
                  ),
                ),
                // Worker Marker & Pulse
                Positioned(
                  top: 30,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        child: Text('Worker is at your location', style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 4),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4C1D95).withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFF4C1D95), width: 2),
                            ),
                            child: const Icon(Icons.person, color: Color(0xFF4C1D95), size: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 8, left: 8, right: 8,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.location_on, color: Color(0xFF4C1D95), size: 14),
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('View Live Location', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.bold, color: const Color(0xFF4C1D95))),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF4C1D95)),
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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

  Widget _buildAdditionalWorkCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.build, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Additional Work?',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'If the worker discovers any additional work, the Society Manager will send you an additional work request for approval.',
            style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFF6B7280)),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 14),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Nothing requires your approval right now.',
                    style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.bold, color: const Color(0xFF065F46)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafeHandsCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_user, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'You are in safe hands',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Your worker is verified and assigned through the cooperative society.',
            style: GoogleFonts.inter(fontSize: 9, color: const Color(0xFF6B7280)),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(Icons.phone_in_talk, color: Color(0xFF4C1D95), size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Need help?', style: GoogleFonts.inter(fontSize: 8, color: const Color(0xFF9CA3AF))),
                    Text('Contact Support', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF111827))),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward, color: Color(0xFF4C1D95), size: 14),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewOrderDetailsButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF310B6E), // Dark purple
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'View Order Details',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
        ],
      ),
    );
  }
}
