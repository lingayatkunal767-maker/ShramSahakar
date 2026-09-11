import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'manual_request_sent_screen.dart';

class ManualBookingFormScreen extends StatefulWidget {
  final Map<String, dynamic> worker;

  const ManualBookingFormScreen({
    super.key,
    required this.worker,
  });

  @override
  State<ManualBookingFormScreen> createState() => _ManualBookingFormScreenState();
}

class _ManualBookingFormScreenState extends State<ManualBookingFormScreen> {
  CustomerStrings get c => languageProvider.customerStrings;

  final TextEditingController _problemController = TextEditingController();
  File? _image;
  final ImagePicker _picker = ImagePicker();

  final String _selectedDate = 'Today';
  final String _selectedTime = '6:00 PM';

  @override
  void dispose() {
    _problemController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _submitRequest() {
    final problem = _problemController.text.trim();
    if (problem.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(c.pleaseDescribeTheProblem)),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ManualRequestSentScreen(
          worker: widget.worker,
          scheduledDate: _selectedDate,
          scheduledTime: _selectedTime,
          problem: problem,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(languageProvider.customerStrings.bookService, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWorkerCard(),
            const SizedBox(height: 24),
            _buildSectionTitle('Describe the Work / Problem'),
            const SizedBox(height: 12),
            _buildTextField(),
            const SizedBox(height: 24),
            _buildSectionTitle('Upload Image (Optional)'),
            const SizedBox(height: 12),
            _buildImageUploader(),
            const SizedBox(height: 24),
            _buildSectionTitle('Schedule Date & Time'),
            const SizedBox(height: 12),
            _buildDateTimePickers(),
            const SizedBox(height: 24),
            _buildSectionTitle('Service & Pricing'),
            const SizedBox(height: 12),
            _buildPricingCard(),
            const SizedBox(height: 100), // Spacing for bottom button
          ],
        ),
      ),
      bottomSheet: _buildBottomBar(),
    );
  }

  Widget _buildWorkerCard() {
    final hasImage = widget.worker['image'] != null;
    final avatarColor = widget.worker['color'] as Color? ?? const Color(0xFF4B2183);
    final initials = widget.worker['initials'] as String? ?? (widget.worker['name'] as String? ?? 'W').substring(0, 1);
    final subtitle = widget.worker['category'] as String?
        ?? widget.worker['distance'] as String?
        ?? 'Professional Worker';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: avatarColor,
            backgroundImage: hasImage ? NetworkImage(widget.worker['image'] as String) : null,
            child: hasImage ? null : Text(initials, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.worker['name'] as String? ?? 'Worker', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF111827))),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (widget.worker['rating'] != null) ...[
                      const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 14),
                      const SizedBox(width: 4),
                      Text('${widget.worker['rating']}', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
                      const SizedBox(width: 4),
                    ],
                    Text(subtitle, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4B5563))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF374151)));
  }

  Widget _buildTextField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: TextField(
        controller: _problemController,
        maxLines: 4,
        style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF111827)),
        decoration: InputDecoration(
          hintText: 'e.g. Kitchen sink pipe is leaking heavily...',
          hintStyle: GoogleFonts.inter(color: const Color(0xFF9CA3AF), fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }

  Widget _buildImageUploader() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFD1D5DB), style: BorderStyle.solid),
        ),
        child: _image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(_image!, fit: BoxFit.cover),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_a_photo_outlined, color: Color(0xFF6B7280)),
                  const SizedBox(height: 8),
                  Text(languageProvider.customerStrings.tapToAddPhoto, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280))),
                ],
              ),
      ),
    );
  }

  Widget _buildDateTimePickers() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Color(0xFF6B7280)),
                const SizedBox(width: 8),
                Text(_selectedDate, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827))),
                const Spacer(),
                const Icon(Icons.arrow_drop_down, color: Color(0xFF6B7280)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Color(0xFF6B7280)),
                const SizedBox(width: 8),
                Text(_selectedTime, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827))),
                const Spacer(),
                const Icon(Icons.arrow_drop_down, color: Color(0xFF6B7280)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPricingCard() {
    final visitCharge = widget.worker['visitCharge'] ?? '100';
    final serviceCharge = widget.worker['serviceCharge'] ?? '400';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _pricingRow('Visiting / Inspection', '₹$visitCharge'),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          _pricingRow('Basic Labour', 'from ₹$serviceCharge'),
          const Divider(height: 1, color: Color(0xFFE5E7EB)),
          _pricingRow('Material', 'At cost'),
          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xFFF9FAFB),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: Color(0xFF6B7280), size: 14),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(languageProvider.customerStrings.finalServiceCostWillBeProvided, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pricingRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF374151))),
          Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF111827))),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _submitRequest,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B0764),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(languageProvider.customerStrings.sendRequest, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );
  }
}
