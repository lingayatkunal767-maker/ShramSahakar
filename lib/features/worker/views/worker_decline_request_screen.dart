import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerDeclineRequestScreen extends StatefulWidget {
  final Map<String, dynamic> worker;
  final String serviceName;
  final String requestId;

  const WorkerDeclineRequestScreen({
    super.key,
    required this.worker,
    required this.serviceName,
    required this.requestId,
  });

  @override
  State<WorkerDeclineRequestScreen> createState() => _WorkerDeclineRequestScreenState();
}

class _WorkerDeclineRequestScreenState extends State<WorkerDeclineRequestScreen> {
  String? _selectedReason;
  late String _selectedDate;
  late String _selectedSlot;

  @override
  void initState() {
    super.initState();
    _selectedDate = languageProvider.strings.tomorrow;
    _selectedSlot = languageProvider.strings.slot2to4;
  }

  TextStyle _appText({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  WorkerStrings get s => languageProvider.strings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        return _buildContent(context);
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            const Divider(height: 1, color: Color(0xFFF2F4F6)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildServiceHeader(),
                    const SizedBox(height: 24),
                    _buildWhyDecliningTitle(),
                    const SizedBox(height: 16),
                    _buildSelectReason(),
                    const SizedBox(height: 16),
                    _buildAddNote(),
                    const SizedBox(height: 16),
                    _buildSuggestTime(),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context); // Pop decline screen
                          Navigator.pop(context); // Pop request screen back to home
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBA1A1A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          languageProvider.strings.confirmDeclineBtn,
                          style: _appText(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF2F4F6),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF191C1E)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3E8FF),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              languageProvider.strings.services,
                              style: _appText(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF6B21A8),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              languageProvider.strings.workerGuildTag,
                              style: _appText(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF8A8D93),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        languageProvider.strings.declineRequest,
                        style: _appText(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF191C1E),
                          letterSpacing: -0.45,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEBEE),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD32F2F),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  languageProvider.strings.decliningStatus,
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFD32F2F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceHeader() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.build, color: Color(0xFF6B21A8), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${languageProvider.strings.serviceRequestHash}${widget.requestId}',
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.serviceName,
                  style: _appText(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F4F6),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Text(
              languageProvider.strings.today200PM,
              style: _appText(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF4C4452),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyDecliningTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          languageProvider.strings.whyAreYouDeclining,
          style: _appText(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E8FF),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                languageProvider.strings.optionalTag2,
                style: _appText(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6B21A8),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              languageProvider.strings.helpsSocietyUnderstand,
              style: _appText(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 1.5,
              ),
            ),
          ],
        ),
        Text(
          languageProvider.strings.availabilityImproveMatching,
          style: _appText(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF6B7280),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSelectReason() {
    final reasons = [
      {'title': languageProvider.strings.reasonNotAvailable, 'subtitle': languageProvider.strings.reasonNotAvailableSub},
      {'title': languageProvider.strings.reasonScheduleConflict, 'subtitle': languageProvider.strings.reasonScheduleConflictSub},
      {'title': languageProvider.strings.reasonTooFar, 'subtitle': languageProvider.strings.reasonTooFarSub},
      {'title': languageProvider.strings.reasonOutsideHours, 'subtitle': languageProvider.strings.shift},
      {'title': languageProvider.strings.reasonNotMySkill, 'subtitle': languageProvider.strings.reasonNotMySkillSub},
      {'title': languageProvider.strings.reasonAlreadyAssigned, 'subtitle': languageProvider.strings.reasonAlreadyAssignedSub},
      {'title': languageProvider.strings.other, 'subtitle': languageProvider.strings.reasonOtherSub},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6B21A8),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      languageProvider.strings.selectAReason,
                      style: _appText(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF4C4452),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                Text(
                  languageProvider.strings.optionalTag2,
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          ...reasons.map((r) => _buildReasonItem(r['title']!, r['subtitle']!)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildReasonItem(String title, String subtitle) {
    bool isSelected = _selectedReason == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedReason = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? const Color(0xFF6B21A8) : const Color(0xFF9CA3AF),
                  width: isSelected ? 6 : 1,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: _appText(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF4B5563),
                ),
              ),
            ),
            Text(
              subtitle,
              style: _appText(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddNote() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.edit_note, size: 16, color: Color(0xFF6B21A8)),
                  const SizedBox(width: 8),
                  Text(
                    languageProvider.strings.addANoteOptional,
                    style: _appText(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF4C4452),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              Text(
                languageProvider.strings.optionalTag2,
                style: _appText(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            languageProvider.strings.tellCustomerSociety,
            style: _appText(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: languageProvider.strings.unavailableHint,
              hintStyle: _appText(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
              filled: true,
              fillColor: const Color(0xFFF9FAFB),
              contentPadding: const EdgeInsets.all(12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF6B21A8)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestTime() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Color(0xFF6B21A8)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        languageProvider.strings.suggestAnotherTimeOptional,
                        style: _appText(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF4C4452),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                languageProvider.strings.optionalTag2,
                style: _appText(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            languageProvider.strings.suggestAnotherTimeDesc,
            style: _appText(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageProvider.strings.suggestedDate,
                      style: _appText(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildDropdown(_selectedDate, [languageProvider.strings.today, languageProvider.strings.tomorrow, languageProvider.strings.dayAfterTomorrow], (v) {
                      if (v != null) setState(() => _selectedDate = v);
                    }),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageProvider.strings.suggestedSlot,
                      style: _appText(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildDropdown(_selectedSlot, [languageProvider.strings.slot12to2, languageProvider.strings.slot2to4, languageProvider.strings.slot4to6], (v) {
                      if (v != null) setState(() => _selectedSlot = v);
                    }),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFFEF3C7)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2.0),
                  child: Icon(Icons.info_outline, size: 16, color: Color(0xFFD97706)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    languageProvider.strings.suggestingTimeDisclaimer,
                    style: _appText(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF92400E),
                      height: 1.5,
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

  Widget _buildDropdown(String value, List<String> options, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF9CA3AF), size: 20),
          style: _appText(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF191C1E),
          ),
          onChanged: onChanged,
          items: options.map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
        ),
      ),
    );
  }
}
