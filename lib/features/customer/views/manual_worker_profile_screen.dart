import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'manual_request_sent_screen.dart';

class ManualWorkerProfileScreen extends StatefulWidget {
  final Map<String, dynamic> worker;
  const ManualWorkerProfileScreen({super.key, required this.worker});

  @override
  State<ManualWorkerProfileScreen> createState() => _ManualWorkerProfileScreenState();
}

class _ManualWorkerProfileScreenState extends State<ManualWorkerProfileScreen> {
  String _selectedDate = 'Today';
  String _selectedTime = '6:00 PM';
  final _problemController = TextEditingController();

  final List<String> _dates = ['Today', 'Tomorrow', 'Day After'];
  final List<String> _times = ['9:00 AM', '11:00 AM', '2:00 PM', '4:00 PM', '6:00 PM', '8:00 PM'];

  @override
  void dispose() {
    _problemController.dispose();
    super.dispose();
  }

  Map<String, dynamic> get w => widget.worker;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWorkerInfo(),
                  const SizedBox(height: 16),
                  _buildChargesCard(),
                  const SizedBox(height: 16),
                  _buildSkillsCard(),
                  const SizedBox(height: 16),
                  _buildScheduleCard(),
                  const SizedBox(height: 16),
                  _buildProblemCard(),
                  const SizedBox(height: 16),
                  _buildWhyVisitCard(),
                  const SizedBox(height: 32),
                  _buildBookButton(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 160,
      floating: false,
      pinned: true,
      backgroundColor: w['color'] as Color,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: w['color'] as Color,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  child: Text(w['initials'] as String, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWorkerInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text(w['name'] as String, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                      if (w['verified'] == true) ...[
                        const SizedBox(width: 6),
                        const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 18),
                      ],
                    ]),
                    Text(w['category'] as String, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF4B5563))),
                    const SizedBox(height: 4),
                    Text(w['society'] as String, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBEB),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFF59E0B)),
                ),
                child: Row(children: [
                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 18),
                  const SizedBox(width: 4),
                  Text('${w['rating']}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                ]),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(children: [
            _statChip(Icons.work_outline, '${w['jobs']} Jobs'),
            const SizedBox(width: 12),
            _statChip(Icons.location_on_outlined, w['distance'] as String),
            const SizedBox(width: 12),
            _statChip(Icons.schedule_outlined, w['experience'] as String),
          ]),
        ],
      ),
    );
  }

  Widget _statChip(IconData icon, String label) {
    return Row(children: [
      Icon(icon, size: 14, color: const Color(0xFF6B7280)),
      const SizedBox(width: 4),
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
    ]);
  }

  Widget _buildChargesCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [(w['color'] as Color), (w['color'] as Color).withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Visiting Charge', style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
              Text('₹${w['visitCharge']}', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                child: Text('Pay on visit', style: GoogleFonts.inter(fontSize: 10, color: Colors.white)),
              ),
            ]),
          ),
          Container(width: 1, height: 60, color: Colors.white30, margin: const EdgeInsets.symmetric(horizontal: 16)),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Service Charge', style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
              Text('₹${w['serviceCharge']}', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              Text('Estimated', style: GoogleFonts.inter(fontSize: 10, color: Colors.white70)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Skills & Expertise', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: (w['skills'] as List<String>).map((skill) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFDBEAFE))),
              child: Text(skill, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF1E3A8A))),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Schedule Visit', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 14),
          Text('Select Date', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          const SizedBox(height: 8),
          Row(
            children: _dates.map((date) => GestureDetector(
              onTap: () => setState(() => _selectedDate = date),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: _selectedDate == date ? const Color(0xFF4B2183) : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _selectedDate == date ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB)),
                ),
                child: Text(date, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _selectedDate == date ? Colors.white : const Color(0xFF374151))),
              ),
            )).toList(),
          ),
          const SizedBox(height: 14),
          Text('Select Time', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _times.map((time) => GestureDetector(
              onTap: () => setState(() => _selectedTime = time),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: _selectedTime == time ? const Color(0xFF4B2183) : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _selectedTime == time ? const Color(0xFF4B2183) : const Color(0xFFE5E7EB)),
                ),
                child: Text(time, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: _selectedTime == time ? Colors.white : const Color(0xFF374151))),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildProblemCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Describe Your Problem', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 10),
          TextField(
            controller: _problemController,
            maxLines: 3,
            style: GoogleFonts.inter(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Briefly describe the issue (e.g., tap is leaking, wiring issue...)',
              hintStyle: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF9CA3AF)),
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyVisitCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFDBEAFE))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF1E3A8A), size: 16),
          const SizedBox(width: 8),
          Expanded(child: Text('₹${w['visitCharge']} visiting charge is collected upon worker arrival for inspection. Service charge of ₹${w['serviceCharge']} is estimated and final cost may vary based on actual work.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A), height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildBookButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ManualRequestSentScreen(
              worker: w,
              scheduledDate: _selectedDate,
              scheduledTime: _selectedTime,
              problem: _problemController.text.isEmpty ? 'Not specified' : _problemController.text,
            ),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: w['color'] as Color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_today_outlined, size: 20),
            const SizedBox(width: 8),
            Text('Book $_selectedDate at $_selectedTime  ·  ₹${w['visitCharge']} Visit', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
