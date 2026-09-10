import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_in_progress_screen.dart'; // Ensure it compiles
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerArrivedScreen extends StatefulWidget {
  const WorkerArrivedScreen({super.key});

  @override
  State<WorkerArrivedScreen> createState() => _WorkerArrivedScreenState();
}

class _WorkerArrivedScreenState extends State<WorkerArrivedScreen> {
  // Checkbox states
  bool _confirmRequest = false;
  bool _inspectProblem = false;
  bool _checkMaterials = false;
  bool _takePhoto = false;

  int get _completedTasks {
    int count = 0;
    if (_confirmRequest) count++;
    if (_inspectProblem) count++;
    if (_checkMaterials) count++;
    if (_takePhoto) count++;
    return count;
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
                    _buildArrivedBanner(),
                    const SizedBox(height: 16),
                    _buildCustomerCard(),
                    const SizedBox(height: 16),
                    _buildTimelineCard(),
                    const SizedBox(height: 16),
                    _buildInspectionChecklist(),
                    const SizedBox(height: 16),
                    _buildJobEvidenceCard(),
                    const SizedBox(height: 16),
                    _buildSmartAssistanceCard(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            _buildBottomDock(context),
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
          Expanded(
            child: Column(
              children: [
                Text(
                  'Job Inspection',
                  style: _appText(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF006A61),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        'Dispatch #8492 • Greenwood Heights',
                        style: _appText(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6B7280),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
    );
  }

  Widget _buildArrivedBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F8F5), // Light teal
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFF006A61),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            "You've Arrived",
                            style: _appText(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF191C1E),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '10:24 AM',
                            style: _appText(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF006A61),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Customer Amit Sharma has been notified that you are at the location.',
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF4C4452),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified_user, size: 14, color: Color(0xFF006A61)),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '₹100 Visiting Fee Secured in Escrow',
                    style: _appText(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF006A61),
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

  Widget _buildCustomerCard() {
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
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFE9D5FF),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    'AS',
                    style: _appText(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF6B21A8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Amit Sharma',
                            style: _appText(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF191C1E),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE0F8F5),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.check, size: 10, color: Color(0xFF006A61)),
                              const SizedBox(width: 2),
                              Text(
                                'Verified',
                                style: _appText(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF006A61),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Primary Member • 4.9',
                            style: _appText(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF6B7280),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.star, size: 12, color: Color(0xFF4C4452)),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.phone, size: 18, color: Color(0xFF191C1E)),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.message, size: 18, color: Color(0xFF191C1E)),
                  ),
                ],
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
            child: Row(
              children: [
                const Icon(Icons.plumbing, size: 18, color: Color(0xFF6B21A8)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Text(
                            languageProvider.strings.plumbingService,
                            style: _appText(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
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
                              'Urgent Leak',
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
                      Text(
                        'Tap Repair & Mixer Inspection',
                        style: _appText(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 18, color: Color(0xFF4C4452)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flat 402, Greenwood Heights',
                        style: _appText(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF191C1E),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Wing B, Sector 4, Satara Central',
                        style: _appText(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFDF4FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.format_quote, size: 16, color: Color(0xFF6B21A8)),
                    const SizedBox(width: 6),
                    Text(
                      'REPORTED ISSUE',
                      style: _appText(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6B21A8),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '"Kitchen tap is leaking constantly and water pressure is fluctuating. Needs urgent inspection and replacement if required."',
                  style: _appText(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4C4452),
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
                ),
              ],
            ),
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
              Flexible(
                child: Text(
                  'Service Timeline',
                  style: _appText(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Step 5 of 9',
                  style: _appText(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6B21A8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildSmallTimelineStep(languageProvider.strings.statusAccepted),
              _buildSmallTimelineLine(),
              _buildSmallTimelineStep('₹100 Paid'),
              _buildSmallTimelineLine(),
              _buildSmallTimelineStep(languageProvider.strings.onTheWay),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: RichText(
              text: TextSpan(
                style: _appText(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF4C4452),
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: 'Step 5 of 9: ',
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                  ),
                  const TextSpan(
                    text: 'On-site diagnostic & pre-repair checklist. Verify conditions before submitting rate-card estimates.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallTimelineStep(String label) {
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: Color(0xFF539C8F),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 12, color: Colors.white),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: _appText(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF4C4452),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallTimelineLine() {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        color: const Color(0xFF539C8F),
      ),
    );
  }

  Widget _buildInspectionChecklist() {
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
                'Before Inspection',
                style: _appText(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF191C1E),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_completedTasks of 4 done',
                  style: _appText(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF6B21A8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildChecklistItem(
            title: 'Confirm customer request',
            subtitle: 'Verify leak location and symptoms directly with the resident.',
            value: _confirmRequest,
            onChanged: (val) => setState(() => _confirmRequest = val ?? false),
          ),
          const SizedBox(height: 12),
          _buildChecklistItem(
            title: 'Inspect the problem',
            subtitle: 'Check tap spindle, rubber washers, mixer valve & pipe joint integrity.',
            value: _inspectProblem,
            onChanged: (val) => setState(() => _inspectProblem = val ?? false),
          ),
          const SizedBox(height: 12),
          _buildChecklistItem(
            title: 'Check required materials',
            subtitle: 'Assess need for Cooperative standard parts, Teflon tape, or valve cartridges.',
            value: _checkMaterials,
            onChanged: (val) => setState(() => _checkMaterials = val ?? false),
          ),
          const SizedBox(height: 12),
          _buildChecklistItem(
            title: 'Take before-service photo',
            subtitle: 'Mandatory condition record for cooperative warranty & damage protection.',
            value: _takePhoto,
            onChanged: (val) => setState(() => _takePhoto = val ?? false),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: const Color(0xFF6B21A8),
              side: const BorderSide(color: Color(0xFF9CA3AF), width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _appText(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF191C1E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: _appText(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobEvidenceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E8FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.camera_alt_outlined, size: 16, color: Color(0xFF6B21A8)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Job Evidence (Before\nService)',
                  style: _appText(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                    height: 1.2,
                  ),
                ),
              ),
              Text(
                'Required',
                style: _appText(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF6B21A8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Take a clear before-service photo to record the initial condition of the job. This protects both you and the customer under Cooperative Guild terms.',
            style: _appText(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF4C4452),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB), // Fallback
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          // Placeholder for tap_basin_leak.jpg
                          child: Icon(Icons.image, size: 40, color: Colors.grey[400]),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.black.withValues(alpha: 0.7), Colors.transparent],
                            ),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tap_Basin_Leak.jpg',
                                style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                'Captured: 10:26 AM',
                                style: _appText(fontSize: 8, color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle),
                          child: const Icon(Icons.check, size: 12, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFDF4FF),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt_outlined, color: Color(0xFF6B21A8), size: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add Photo',
                        style: _appText(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF191C1E),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'JPG/PNG up to 10MB',
                        style: _appText(
                          fontSize: 9,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSmartAssistanceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F5FF), // Very light purple
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3E8FF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFF500088),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.smart_toy_outlined, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Smart Worker Assistance',
                  style: _appText(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF191C1E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFF500088),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'Co-op AI',
                  style: _appText(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Get immediate diagnostic help identifying faucet model specifications, standard cooperative rate cards, recommended replacement cartridges, and structural inspection notes.',
            style: _appText(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF4C4452),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.build_circle_outlined, size: 14, color: Color(0xFF4C4452)),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Technician Toolkit v2.4',
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF4C4452),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2)),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Get Assistance ',
                      style: _appText(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF500088),
                      ),
                    ),
                    const Icon(Icons.flash_on, size: 14, color: Color(0xFF500088)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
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
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _completedTasks == 4 ? () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WorkerInProgressScreen()),
              );
            } : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF500088),
              disabledBackgroundColor: const Color(0xFFE5E7EB),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "Start Inspection",
              style: _appText(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _completedTasks == 4 ? Colors.white : const Color(0xFF9CA3AF),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
