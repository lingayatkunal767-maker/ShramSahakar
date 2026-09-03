import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'worker_in_progress_screen.dart';

class WorkerArrivedScreen extends StatefulWidget {
  const WorkerArrivedScreen({super.key});

  @override
  State<WorkerArrivedScreen> createState() => _WorkerArrivedScreenState();
}

class _WorkerArrivedScreenState extends State<WorkerArrivedScreen> {
  final _labourController = TextEditingController(text: '300');
  final _materialController = TextEditingController(text: '250');
  final _additionalController = TextEditingController(text: '0');
  final _notesController = TextEditingController(text: 'Replace damaged pipe, install new pipe, test connection, clean area.');
  final _durationController = TextEditingController(text: '2-3 hours');

  XFile? _inspectionPhoto;
  final ImagePicker _picker = ImagePicker();

  int get _total =>
      (int.tryParse(_labourController.text) ?? 0) +
      (int.tryParse(_materialController.text) ?? 0) +
      (int.tryParse(_additionalController.text) ?? 0);

  @override
  void dispose() {
    _labourController.dispose();
    _materialController.dispose();
    _additionalController.dispose();
    _notesController.dispose();
    _durationController.dispose();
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
                  _buildArrivedBanner(),
                  const SizedBox(height: 16),
                  _buildJobCard(),
                  const SizedBox(height: 16),
                  _buildInspectionPhotoCard(),
                  const SizedBox(height: 16),
                  _buildEstimateForm(),
                  const SizedBox(height: 16),
                  _buildTotalCard(),
                  const SizedBox(height: 16),
                  _buildWorkDetailsForm(),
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
      title: Text('Arrived – Submit Estimate', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF3B0764))),
    );
  }

  Widget _buildArrivedBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF86EFAC))),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 28),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('You have arrived!', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF166534))),
            Text('Inspect the problem and fill in the estimate below.', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF166534))),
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
        Text('Job Summary', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
        const SizedBox(height: 10),
        _summaryRow(Icons.build_outlined, 'Plumbing — Kitchen sink is leaking.'),
        const SizedBox(height: 6),
        _summaryRow(Icons.location_on_outlined, 'Ahmednagar, Maharashtra'),
        const SizedBox(height: 6),
        _summaryRow(Icons.tag, 'Booking ID: #SRV-9082'),
      ]),
    );
  }

  Widget _summaryRow(IconData icon, String text) {
    return Row(children: [
      Icon(icon, size: 14, color: const Color(0xFF6B7280)),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151)))),
    ]);
  }

  Widget _buildInspectionPhotoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Inspection Photo', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          Text('Optional — helps customer understand the problem', style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF9CA3AF))),
          const SizedBox(height: 12),
          if (_inspectionPhoto != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(File(_inspectionPhoto!.path), height: 150, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => setState(() => _inspectionPhoto = null),
              icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
              label: Text('Remove', style: GoogleFonts.inter(fontSize: 12, color: Colors.red)),
            ),
          ] else
            Row(
              children: [
                Expanded(child: OutlinedButton.icon(
                  onPressed: () async {
                    final img = await _picker.pickImage(source: ImageSource.camera);
                    if (img != null) setState(() => _inspectionPhoto = img);
                  },
                  icon: const Icon(Icons.camera_alt_outlined, size: 16),
                  label: Text('Take Photo', style: GoogleFonts.inter(fontSize: 13)),
                  style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF4B2183), side: const BorderSide(color: Color(0xFF4B2183))),
                )),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(
                  onPressed: () async {
                    final img = await _picker.pickImage(source: ImageSource.gallery);
                    if (img != null) setState(() => _inspectionPhoto = img);
                  },
                  icon: const Icon(Icons.photo_library_outlined, size: 16),
                  label: Text('Gallery', style: GoogleFonts.inter(fontSize: 13)),
                  style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF4B2183), side: const BorderSide(color: Color(0xFF4B2183))),
                )),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildEstimateForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Service Estimate (₹)', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 14),
          _amountField('Labour Charges', _labourController),
          const SizedBox(height: 12),
          _amountField('Material Charges', _materialController),
          const SizedBox(height: 12),
          _amountField('Additional Charges', _additionalController),
        ],
      ),
    );
  }

  Widget _amountField(String label, TextEditingController controller) {
    return Row(
      children: [
        Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151)))),
        const SizedBox(width: 12),
        SizedBox(
          width: 110,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              prefixText: '₹',
              prefixStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF4B2183)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTotalCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF4B2183),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total Service Cost', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
          Text('₹$_total', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildWorkDetailsForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Work Details', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF4B5563))),
          const SizedBox(height: 14),
          Text('Estimated Duration', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          const SizedBox(height: 6),
          TextField(
            controller: _durationController,
            style: GoogleFonts.inter(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'e.g. 2-3 hours',
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
            ),
          ),
          const SizedBox(height: 14),
          Text('Work to be done', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
          const SizedBox(height: 6),
          TextField(
            controller: _notesController,
            maxLines: 4,
            style: GoogleFonts.inter(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Describe the work steps...',
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF4B2183))),
            ),
          ),
        ],
      ),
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
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Send Estimate?'),
                  content: Text('You are sending an estimate of ₹$_total to the customer.\nThey will need to approve before you start.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkerInProgressScreen()));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B2183)),
                      child: const Text('Send Estimate', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B2183),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('Send Estimate to Customer  ₹$_total', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)),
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
