import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_estimate_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';
import '../../customer/views/chat_screen.dart';

class WorkerInProgressScreen extends StatefulWidget {
  const WorkerInProgressScreen({super.key});

  @override
  State<WorkerInProgressScreen> createState() => _WorkerInProgressScreenState();
}

class _WorkerInProgressScreenState extends State<WorkerInProgressScreen> {
  final Set<String> _selectedWork = {'Repair', 'Replacement'};
  final List<String> _materials = ['Tap Washer', 'Ceramic Disc', 'Pipe Wrench', 'Teflon Tape'];
  final TextEditingController _materialController = TextEditingController();

  @override
  void dispose() {
    _materialController.dispose();
    super.dispose();
  }
  
  TextStyle _appText({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? fontStyle,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: fontStyle,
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
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _buildTimelineCard(),
                    const SizedBox(height: 16),
                    _buildCustomerServiceCard(),
                    const SizedBox(height: 24),
                    _buildWhatDidYouFindSection(),
                    const SizedBox(height: 24),
                    _buildRequiredWorkSection(),
                    const SizedBox(height: 24),
                    _buildMaterialsSection(),
                    const SizedBox(height: 24),
                    _buildEvidenceSection(),
                    const SizedBox(height: 24),
                    _buildBottomDock(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFF2F4F6),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, size: 20, color: Color(0xFF191C1E)),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languageProvider.strings.inspectionDetails,
                  style: _appText(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  languageProvider.strings.dispatch8492Greenwood,
                  style: _appText(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B7280),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      languageProvider.strings.step1Title,
                      style: _appText(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6B21A8),
                      ),
                    ),
                    Text(
                      languageProvider.strings.of2Title,
                      style: _appText(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6B21A8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F4F6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.more_vert, size: 20, color: Color(0xFF191C1E)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                languageProvider.strings.jobTimeline,
                style: _appText(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF191C1E),
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                languageProvider.strings.stage5Of9Active,
                style: _appText(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF006A61),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildTimelineDot(done: true),
              _buildTimelineLine(done: true),
              _buildTimelineDot(done: true),
              _buildTimelineLine(done: true),
              _buildTimelineDot(done: true),
              _buildTimelineLine(done: true),
              _buildTimelineDot(done: true),
              _buildTimelineLine(done: true),
              _buildTimelineDot(done: true),
              _buildTimelineLine(done: true),
              _buildTimelineDot(active: true, number: '6'),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '7'),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '8'),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '9'),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F8F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, size: 18, color: Color(0xFF006A61)),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF006A61),
                        height: 1.4,
                      ),
                      children: [
                        TextSpan(
                          text: languageProvider.strings.inspectionCompleteTitle,
                          style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
                        ),
                        TextSpan(
                          text: languageProvider.strings.reviewFindingsEstimate,
                        ),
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

  Widget _buildTimelineDot({bool done = false, bool active = false, String? number}) {
    if (done) {
      return Container(
        width: 16,
        height: 4,
        decoration: BoxDecoration(
          color: const Color(0xFF006A61),
          borderRadius: BorderRadius.circular(2),
        ),
      );
    }
    if (active) {
      return Container(
        width: 16,
        height: 4,
        decoration: BoxDecoration(
          color: const Color(0xFF6B21A8),
          borderRadius: BorderRadius.circular(2),
        ),
      );
    }
    return Container(
      width: 16,
      height: 4,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildTimelineLine({bool done = false}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        color: done ? const Color(0xFF006A61) : const Color(0xFFE5E7EB),
      ),
    );
  }

  Widget _buildCustomerServiceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E8FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.plumbing, size: 20, color: Color(0xFF6B21A8)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Text(
                          languageProvider.strings.plumbingService,
                          style: _appText(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF191C1E),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEE2E2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            languageProvider.strings.emergencyLeakTag,
                            style: _appText(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFB91C1C),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      children: [
                        Text(
                          languageProvider.strings.amitSharma2,
                          style: _appText(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.verified, size: 12, color: Color(0xFF006A61)),
                            const SizedBox(width: 2),
                            Text(
                              languageProvider.strings.verifiedMember,
                              style: _appText(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF006A61),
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
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF4C4452)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        languageProvider.strings.addressGreenwoodSatara,
                        style: _appText(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF4C4452),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F8F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.verified_user, size: 14, color: Color(0xFF006A61)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          languageProvider.strings.feePaidVerified,
                          style: _appText(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006A61),
                          ),
                        ),
                      ),
                      Text(
                        languageProvider.strings.coopEscrowed,
                        style: _appText(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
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

  Widget _buildWhatDidYouFindSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              languageProvider.strings.whatDidYouFind,
              style: _appText(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF191C1E),
              ),
            ),
            Text(
              languageProvider.strings.diagnosticLog,
              style: _appText(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          languageProvider.strings.documentIssuesDesc,
          style: _appText(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4C4452),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: const EdgeInsets.only(left: 48),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF006A61),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  languageProvider.strings.disassembledMixerText,
                  style: _appText(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '10:32 AM',
                      style: _appText(
                        fontSize: 10,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.done_all,
                      size: 12,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Type your findings...',
                    hintStyle: _appText(
                      fontSize: 14,
                      color: const Color(0xFF9CA3AF),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 4),
                decoration: const BoxDecoration(
                  color: Color(0xFF006A61),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.mic, color: Colors.white, size: 20),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRequiredWorkSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              languageProvider.strings.requiredWork,
              style: _appText(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF191C1E),
              ),
            ),
            Text(
              languageProvider.strings.selectAllApply,
              style: _appText(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildInteractiveWorkChip(languageProvider.strings.repair, 'Repair'),
            _buildInteractiveWorkChip(languageProvider.strings.replacement, 'Replacement'),
            _buildInteractiveWorkChip(languageProvider.strings.installation, 'Installation'),
            _buildInteractiveWorkChip(languageProvider.strings.maintenance, 'Maintenance'),
            _buildInteractiveWorkChip(languageProvider.strings.other, 'Other'),
          ],
        ),
      ],
    );
  }

  Widget _buildInteractiveWorkChip(String label, String key) {
    final selected = _selectedWork.contains(key);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _selectedWork.remove(key);
          } else {
            _selectedWork.add(key);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF500088) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? Icons.check : Icons.add,
              size: 14,
              color: selected ? Colors.white : const Color(0xFF4C4452),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: _appText(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                color: selected ? Colors.white : const Color(0xFF4C4452),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          languageProvider.strings.materialsTools,
          style: _appText(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          languageProvider.strings.diagnosticNotesDesc,
          style: _appText(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4C4452),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: _materialController,
                  decoration: InputDecoration(
                    hintText: languageProvider.strings.addMaterialHint,
                    hintStyle: _appText(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF9CA3AF),
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                if (_materialController.text.trim().isNotEmpty) {
                  setState(() {
                    _materials.add(_materialController.text.trim());
                    _materialController.clear();
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.add, size: 16, color: Color(0xFF6B21A8)),
                    const SizedBox(width: 4),
                    Text(
                      languageProvider.strings.addLabel,
                      style: _appText(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6B21A8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _materials.map((m) => _buildMaterialTag(m)).toList(),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, size: 14, color: Color(0xFF006A61)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                languageProvider.strings.autoSuggestNote,
                style: _appText(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF006A61),
                  fontStyle: FontStyle.italic,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMaterialTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: _appText(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF4C4452),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () {
              setState(() {
                _materials.remove(label);
              });
            },
            child: const Icon(Icons.close, size: 12, color: Color(0xFF4C4452)),
          ),
        ],
      ),
    );
  }

  Widget _buildEvidenceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              languageProvider.strings.beforeEvidenceTitle,
              style: _appText(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF191C1E),
                height: 1.2,
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    languageProvider.strings.mandatoryTag,
                    style: _appText(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFB91C1C),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  languageProvider.strings.photos1Of2,
                  style: _appText(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF006A61),
                    height: 1.2,
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          languageProvider.strings.beforePhotoDesc,
          style: _appText(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4C4452),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 140,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Icon(Icons.image, size: 60, color: Colors.grey[400]),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF006A61),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check, size: 10, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        languageProvider.strings.capturedTag,
                        style: _appText(fontSize: 8, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.delete_outline, size: 14, color: Colors.white),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        languageProvider.strings.faucetLeakImg,
                        style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        languageProvider.strings.capturedTime1028,
                        style: _appText(fontSize: 9, color: const Color(0xFF6B7280)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

    Widget _buildBottomDock(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WorkerEstimateScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF500088),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      languageProvider.strings.continueToEstimate,
                      style: _appText(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              languageProvider.strings.noCustomerChargesMsg,
              style: _appText(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
