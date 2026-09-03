import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class WorkerCompleteScreen extends StatefulWidget {
  const WorkerCompleteScreen({super.key});

  @override
  State<WorkerCompleteScreen> createState() => _WorkerCompleteScreenState();
}

class _WorkerCompleteScreenState extends State<WorkerCompleteScreen> {
  XFile? _beforePhoto;
  XFile? _afterPhoto;
  final _workSummaryController = TextEditingController(
    text: 'Replaced damaged pipe under kitchen sink, installed new PVC pipe, tested for leaks, cleaned up work area.',
  );
  bool _confirmed = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _workSummaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoBanner(),
                  const SizedBox(height: 16),
                  _buildJobSummaryCard(),
                  const SizedBox(height: 16),
                  _buildPhotosCard(),
                  const SizedBox(height: 16),
                  _buildWorkSummaryCard(),
                  const SizedBox(height: 16),
                  _buildEarningsSummaryCard(),
                  const SizedBox(height: 16),
                  _buildConfirmCheckbox(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          _buildFooter(context),
        ],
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
      title: Text('Complete Job', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFF59E0B))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF92400E), size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text('Upload before & after photos and fill in your work summary. The customer will receive the final bill once you submit.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF92400E), height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildJobSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Job Summary', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const Divider(height: 16, color: Color(0xFFE5E7EB)),
          _row(Icons.build_outlined, 'Service', 'Plumbing'),
          const SizedBox(height: 6),
          _row(Icons.warning_amber_outlined, 'Problem', 'Kitchen sink is leaking.'),
          const SizedBox(height: 6),
          _row(Icons.person_outline, 'Customer', 'Rahul Sharma'),
          const SizedBox(height: 6),
          _row(Icons.access_time, 'Started', 'Today · 6:20 PM'),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Row(children: [
      Icon(icon, size: 14, color: const Color(0xFF6B7280)),
      const SizedBox(width: 8),
      SizedBox(width: 70, child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280)))),
      Expanded(child: Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF111827)))),
    ]);
  }

  Widget _buildPhotosCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Work Photos', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          Text('Upload before & after to share with the customer.', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _photoSlot('Before', _beforePhoto, () => _pickPhoto(true))),
              const SizedBox(width: 12),
              Expanded(child: _photoSlot('After', _afterPhoto, () => _pickPhoto(false))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _photoSlot(String label, XFile? photo, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: photo != null
                ? Stack(
                    children: [
                      Image.file(File(photo.path), height: 110, width: double.infinity, fit: BoxFit.cover),
                      Positioned(
                        top: 4, right: 4,
                        child: GestureDetector(
                          onTap: () => setState(() { if (label == 'Before') _beforePhoto = null; else _afterPhoto = null; }),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: const Icon(Icons.close, size: 14, color: Colors.red),
                          ),
                        ),
                      ),
                    ],
                  )
                : Container(
                    height: 110, width: double.infinity,
                    decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFD1D5DB), style: BorderStyle.solid)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.add_photo_alternate_outlined, color: Color(0xFF9CA3AF), size: 28),
                      const SizedBox(height: 4),
                      Text('Tap to upload', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
                    ]),
                  ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickPhoto(bool isBefore) async {
    final result = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (_) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(leading: const Icon(Icons.camera_alt_outlined), title: const Text('Take Photo'), onTap: () => Navigator.pop(context, ImageSource.camera)),
          ListTile(leading: const Icon(Icons.photo_library_outlined), title: const Text('Choose from Gallery'), onTap: () => Navigator.pop(context, ImageSource.gallery)),
        ]),
      ),
    );
    if (result != null) {
      final img = await _picker.pickImage(source: result);
      if (img != null) setState(() { if (isBefore) _beforePhoto = img; else _afterPhoto = img; });
    }
  }

  Widget _buildWorkSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Work Summary', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 8),
          Text('Describe the work you did (visible to customer in invoice).', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
          const SizedBox(height: 10),
          TextField(
            controller: _workSummaryController,
            maxLines: 4,
            style: GoogleFonts.inter(fontSize: 13),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDD6FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Earnings Summary', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
          const Divider(height: 16, color: Color(0xFFDDD6FE)),
          _earningRow('Visiting / Inspection', '₹100', paid: true),
          const SizedBox(height: 8),
          _earningRow('Service (from customer payment)', '₹550', paid: false),
          const Divider(height: 16, color: Color(0xFFDDD6FE)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF4B2183))),
            Text('₹650', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF4B2183))),
          ]),
        ],
      ),
    );
  }

  Widget _earningRow(String label, String value, {required bool paid}) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563)))),
      if (paid) Row(children: [
        const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 12),
        const SizedBox(width: 4),
        Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF16A34A))),
      ]) else
        Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF9CA3AF))),
    ]);
  }

  Widget _buildConfirmCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _confirmed,
          onChanged: (v) => setState(() => _confirmed = v ?? false),
          activeColor: const Color(0xFF4B2183),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _confirmed = !_confirmed),
            child: Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text('I confirm that the work is completed as per the approved estimate and the customer is satisfied.', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151), height: 1.4)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _confirmed
                ? () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Work Submitted!'),
                      content: const Text('The customer has been notified. The final bill of ₹550 has been sent to them for payment.'),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.of(context).popUntil((route) => route.isFirst);
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B2183)),
                          child: const Text('Back to Home', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  )
                : () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please confirm the work is complete first.'))),
            style: ElevatedButton.styleFrom(
              backgroundColor: _confirmed ? const Color(0xFF16A34A) : const Color(0xFF9CA3AF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Submit & Notify Customer', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ),
      ),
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
