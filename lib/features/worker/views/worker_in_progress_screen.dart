import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_complete_screen.dart';

class WorkerInProgressScreen extends StatelessWidget {
  const WorkerInProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusBanner(),
            const SizedBox(height: 16),
            _buildJobCard(),
            const SizedBox(height: 16),
            _buildApprovedEstimateCard(),
            const SizedBox(height: 16),
            _buildProgressCard(),
            const SizedBox(height: 16),
            _buildEarningsCard(),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Mark Work as Complete?'),
                    content: const Text('This will notify the customer that the service is finished.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Not Yet')),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerCompleteScreen()));
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                        child: const Text('Yes, Complete', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle, size: 20),
                    const SizedBox(width: 8),
                    Text('Mark Work as Complete', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF4B2183)), onPressed: () => Navigator.pop(context)),
      title: Text('Service In Progress', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
    );
  }

  Widget _buildStatusBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFDBEAFE))),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: Color(0xFF1E3A8A), shape: BoxShape.circle),
            child: const Icon(Icons.build, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Service In Progress', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF1E3A8A))),
            Text('Customer estimate approved. Work has started.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E3A8A))),
          ])),
        ],
      ),
    );
  }

  Widget _buildJobCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Job Details', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
            child: Text('Active', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
          ),
        ]),
        const Divider(height: 20, color: Color(0xFFE5E7EB)),
        _row(Icons.build_outlined, 'Service', 'Plumbing'),
        const SizedBox(height: 8),
        _row(Icons.person_outline, 'Customer', 'Rahul Sharma'),
        const SizedBox(height: 8),
        _row(Icons.location_on_outlined, 'Address', 'Ahmednagar, Maharashtra'),
        const SizedBox(height: 8),
        _row(Icons.access_time, 'Started', 'Today · 6:20 PM'),
        const SizedBox(height: 8),
        _row(Icons.tag, 'Booking ID', '#SRV-9082'),
      ]),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Row(children: [
      Icon(icon, size: 16, color: const Color(0xFF6B7280)),
      const SizedBox(width: 10),
      SizedBox(width: 70, child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)))),
      Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
    ]);
  }

  Widget _buildApprovedEstimateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Approved Estimate', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          Row(children: [
            const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
            const SizedBox(width: 4),
            Text('Approved', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF166534))),
          ]),
        ]),
        const Divider(height: 20, color: Color(0xFFE5E7EB)),
        _billRow('Labour', '₹300'),
        const SizedBox(height: 8),
        _billRow('Material', '₹250'),
        const SizedBox(height: 8),
        _billRow('Additional', '₹0'),
        const Divider(height: 16, color: Color(0xFFE5E7EB)),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Total Service', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          Text('₹550', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
        ]),
      ]),
    );
  }

  Widget _billRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
    ]);
  }

  Widget _buildProgressCard() {
    final steps = [
      {'label': 'Request Accepted', 'done': true},
      {'label': 'Arrived & Inspected', 'done': true},
      {'label': 'Estimate Approved', 'done': true},
      {'label': 'Work In Progress', 'done': false, 'active': true},
      {'label': 'Work Complete', 'done': false},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Job Progress', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            final isDone = steps[i]['done'] as bool;
            final isActive = (steps[i]['active'] ?? false) as bool;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(children: [
                  Container(
                    width: 22, height: 22,
                    decoration: BoxDecoration(
                      color: isDone ? const Color(0xFF16A34A) : isActive ? const Color(0xFF4B2183) : const Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: isDone ? const Icon(Icons.check, color: Colors.white, size: 13) : isActive ? const Icon(Icons.radio_button_checked, color: Colors.white, size: 13) : null,
                  ),
                  if (!isLast) Container(width: 2, height: 28, color: isDone ? const Color(0xFF16A34A) : const Color(0xFFE5E7EB)),
                ]),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(steps[i]['label'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: (isDone || isActive) ? FontWeight.w600 : FontWeight.w400, color: (isDone || isActive) ? const Color(0xFF111827) : const Color(0xFF9CA3AF))),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDD6FE)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Your Earnings', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Visiting / Inspection', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          Row(children: [
            const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 14),
            const SizedBox(width: 4),
            Text('₹100 Collected', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
          ]),
        ]),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Service Earnings', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          Text('₹550 (pending)', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF9CA3AF))),
        ]),
        const Divider(height: 16, color: Color(0xFFDDD6FE)),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Total Earnings (after completion)', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
          Text('₹650', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
        ]),
      ]),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, 'Home', false),
            _navItem(Icons.calendar_today_outlined, 'Jobs', true),
            Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: Color(0xFF4B2183), shape: BoxShape.circle), child: const Icon(Icons.mic, color: Colors.white, size: 24)),
            _navItem(Icons.location_on_outlined, 'Tracking', false),
            _navItem(Icons.person_outline, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), size: 22),
      const SizedBox(height: 4),
      Text(label, style: GoogleFonts.inter(fontSize: 10, color: active ? const Color(0xFF4B2183) : const Color(0xFF9CA3AF), fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
    ]);
  }
}
