import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'manual_confirm_visit_screen.dart';

class ManualRequestSentScreen extends StatefulWidget {
  final Map<String, dynamic> worker;
  final String scheduledDate;
  final String scheduledTime;
  final String problem;

  const ManualRequestSentScreen({
    super.key,
    required this.worker,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.problem,
  });

  @override
  State<ManualRequestSentScreen> createState() => _ManualRequestSentScreenState();
}

class _ManualRequestSentScreenState extends State<ManualRequestSentScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _workerAccepted = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Map<String, dynamic> get w => widget.worker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)), onPressed: () => Navigator.pop(context)),
        title: Text('Request Sent', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatusCard(),
            const SizedBox(height: 20),
            _buildWorkerCard(),
            const SizedBox(height: 16),
            _buildBookingDetailsCard(),
            const SizedBox(height: 16),
            _buildWhatsNextCard(),
            const SizedBox(height: 24),
            if (!_workerAccepted) _buildDemoAcceptButton(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [(w['color'] as Color).withOpacity(0.9), (w['color'] as Color)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          if (!_workerAccepted)
            ScaleTransition(
              scale: _pulseAnimation,
              child: Container(
                width: 70, height: 70,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                child: const Icon(Icons.schedule_send_rounded, color: Colors.white, size: 34),
              ),
            )
          else
            Container(
              width: 70, height: 70,
              decoration: const BoxDecoration(color: Color(0x3316A34A), shape: BoxShape.circle),
              child: const Icon(Icons.check_circle, color: Colors.white, size: 40),
            ),
          const SizedBox(height: 16),
          Text(
            _workerAccepted ? 'Request Accepted!' : 'Request Sent!',
            style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            _workerAccepted
                ? '${w['name']} accepted your request.\nProceed to confirm the visit.'
                : 'Waiting for ${w['name']} to accept your request...',
            style: GoogleFonts.inter(fontSize: 13, color: Colors.white70, height: 1.4),
            textAlign: TextAlign.center,
          ),
          if (_workerAccepted) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ManualConfirmVisitScreen(worker: w, scheduledDate: widget.scheduledDate, scheduledTime: widget.scheduledTime)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: w['color'] as Color,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Confirm Visit & Pay ₹${w['visitCharge']}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Row(children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: (w['color'] as Color).withOpacity(0.15),
          child: Text(w['initials'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: w['color'] as Color)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(w['name'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          Text(w['category'] as String, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
          Text(w['society'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)), overflow: TextOverflow.ellipsis),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Row(children: [
            const Icon(Icons.star, color: Color(0xFFF59E0B), size: 14),
            const SizedBox(width: 4),
            Text('${w['rating']}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
          ]),
          Text(w['distance'] as String, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
        ]),
      ]),
    );
  }

  Widget _buildBookingDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Booking Details', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const Divider(height: 20, color: Color(0xFFE5E7EB)),
          _detailRow(Icons.build_outlined, 'Service', w['category'] as String),
          const SizedBox(height: 8),
          _detailRow(Icons.warning_amber_outlined, 'Problem', widget.problem),
          const SizedBox(height: 8),
          _detailRow(Icons.calendar_today_outlined, 'Date', widget.scheduledDate),
          const SizedBox(height: 8),
          _detailRow(Icons.access_time, 'Time', widget.scheduledTime),
          const SizedBox(height: 8),
          _detailRow(Icons.currency_rupee, 'Visit Charge', '₹${w['visitCharge']}'),
          const SizedBox(height: 8),
          _detailRow(Icons.receipt_outlined, 'Est. Service', '₹${w['serviceCharge']}'),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 16, color: const Color(0xFF6B7280)),
      const SizedBox(width: 10),
      SizedBox(width: 90, child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)))),
      Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
    ]);
  }

  Widget _buildWhatsNextCard() {
    final steps = [
      {'done': true, 'label': 'Request sent to ${w['name']}'},
      {'done': _workerAccepted, 'label': 'Worker accepts your request'},
      {'done': false, 'label': 'Pay ₹${w['visitCharge']} visiting charge'},
      {'done': false, 'label': 'Worker arrives & inspects'},
      {'done': false, 'label': 'Get estimate, approve & work begins'},
      {'done': false, 'label': 'Work complete — pay final bill'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What's Next", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 12),
          ...List.generate(steps.length, (i) {
            final isDone = steps[i]['done'] as bool;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(children: [
                  Container(
                    width: 20, height: 20,
                    decoration: BoxDecoration(
                      color: isDone ? const Color(0xFF16A34A) : const Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: isDone ? const Icon(Icons.check, color: Colors.white, size: 12) : null,
                  ),
                  if (!isLast) Container(width: 2, height: 22, color: isDone ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB)),
                ]),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(steps[i]['label'] as String, style: GoogleFonts.inter(fontSize: 13, color: isDone ? const Color(0xFF111827) : const Color(0xFF9CA3AF), fontWeight: isDone ? FontWeight.w600 : FontWeight.w400)),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDemoAcceptButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFCD34D)),
      ),
      child: Column(
        children: [
          const Row(children: [
            Icon(Icons.developer_mode, color: Color(0xFF92400E), size: 14),
            SizedBox(width: 6),
            Text('Demo Mode – Simulate Worker Accept', style: TextStyle(fontSize: 12, color: Color(0xFF92400E), fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => _workerAccepted = true),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF59E0B), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: const Text('Simulate: Worker Accepted Request'),
            ),
          ),
        ],
      ),
    );
  }
}
