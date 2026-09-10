import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sih_app/features/worker/views/worker_job_success_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerCompleteScreen extends StatefulWidget {
  const WorkerCompleteScreen({super.key});

  @override
  State<WorkerCompleteScreen> createState() => _WorkerCompleteScreenState();
}

class _WorkerCompleteScreenState extends State<WorkerCompleteScreen> {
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
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildStepper(),
                    const SizedBox(height: 24),
                    _buildCustomerJobCard(),
                    const SizedBox(height: 32),
                    _buildAfterServiceEvidenceSection(),
                    const SizedBox(height: 32),
                    _buildTechnicianNoteSection(),
                    const SizedBox(height: 32),
                    _buildQuickVerificationSection(),
                    const SizedBox(height: 32),
                    _buildWhatHappensNextSection(),
                    const SizedBox(height: 32), 
                    _buildBottomDock(),
                    const SizedBox(height: 32),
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
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        languageProvider.strings.completeServiceTitle,
                        style: GoogleFonts.ptSerif(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E8FF), // Light purple
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        languageProvider.strings.inProgress,
                        style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF500088)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  languageProvider.strings.dispatch8492WorkSubmission,
                  style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Color(0xFF191C1E)),
        ],
      ),
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStep(label: languageProvider.strings.request, isCompleted: true, isLast: false),
            _buildStepLine(isCompleted: true),
            _buildStep(label: languageProvider.strings.paid, isCompleted: true, isLast: false),
            _buildStepLine(isCompleted: true),
            _buildStep(label: languageProvider.strings.inspectionStep, isCompleted: true, isLast: false),
            _buildStepLine(isCompleted: true),
            _buildStep(label: languageProvider.strings.repair, isCompleted: true, isLast: false),
            _buildStepLine(isCompleted: true),
            _buildCurrentStep(label: languageProvider.strings.submitFinalStep),
          ],
        ),
      ),
    );
  }

  Widget _buildStep({required String label, required bool isCompleted, required bool isLast}) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: isCompleted ? const Color(0xFF006A61) : const Color(0xFFE5E7EB),
            shape: BoxShape.circle,
          ),
          child: isCompleted ? const Icon(Icons.check, size: 10, color: Colors.white) : null,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: _appText(
            fontSize: 10,
            fontWeight: isCompleted ? FontWeight.w700 : FontWeight.w500,
            color: isCompleted ? const Color(0xFF191C1E) : const Color(0xFF9CA3AF),
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine({required bool isCompleted}) {
    return Container(
      width: 16,
      height: 1,
      color: isCompleted ? const Color(0xFF006A61) : const Color(0xFFE5E7EB),
      margin: const EdgeInsets.symmetric(horizontal: 4),
    );
  }

  Widget _buildCurrentStep({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Color(0xFF500088),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: _appText(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF500088),
              height: 1.1,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerJobCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3E8FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.build_circle, color: Color(0xFF500088), size: 20),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            languageProvider.strings.plumbingServiceCaps,
                            style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF500088), letterSpacing: 0.5),
                          ),
                          Text(
                            languageProvider.strings.amitSharma2,
                            style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(languageProvider.strings.fixedTariff, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF4C4452)),
              const SizedBox(width: 4),
              Expanded(child: Text(languageProvider.strings.flat402GreenwoodSec14, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)))),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(languageProvider.strings.approvedJobTotal, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.check_circle_outline, size: 12, color: Color(0xFF006A61)),
                        const SizedBox(width: 4),
                        Expanded(child: Text(languageProvider.strings.customerApprovedEstimate, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)))),
                      ],
                    ),
                  ],
                ),
              ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(languageProvider.strings.rs490, style: _appText(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 2),
                      Text(languageProvider.strings.rs100VisitingFeePreSettled, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)), textAlign: TextAlign.right),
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

  Widget _buildAfterServiceEvidenceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.strings.afterServiceEvidence, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  const SizedBox(height: 2),
                  Text(languageProvider.strings.uploadPhotoForWarranty, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF90F2E2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(languageProvider.strings.mandatoryTag, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildBeforePhotoCard()),
            const SizedBox(width: 12),
            Expanded(child: _buildAfterPhotoCard()),
          ],
        ),
      ],
    );
  }

  Widget _buildBeforePhotoCard() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey[300],
            ),
            // Placeholder for an actual image
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?q=80&w=300&auto=format&fit=crop', // plumbing placeholder
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, size: 10, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(languageProvider.strings.time1028AM, style: _appText(fontSize: 9, fontWeight: FontWeight.w400, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(languageProvider.strings.beforeServiceTag, style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)))),
              const Icon(Icons.check_circle_outline, size: 14, color: Color(0xFF006A61)),
            ],
          ),
          const SizedBox(height: 2),
          Text(languageProvider.strings.diagnosedFixtureLeak, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
        ],
      ),
    );
  }

  Widget _buildAfterPhotoCard() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: const Color(0xFFF2F4F6),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B21A8),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(languageProvider.strings.takeAfterPhoto, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  Text(languageProvider.strings.fixedMixerInPosition, style: _appText(fontSize: 9, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(languageProvider.strings.afterServiceTag, style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)))),
              Text(languageProvider.strings.attachAction, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
            ],
          ),
          const SizedBox(height: 2),
          Text(languageProvider.strings.readyForCapture, style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF006A61))),
        ],
      ),
    );
  }

  Widget _buildTechnicianNoteSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(languageProvider.strings.technicianNote, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
            Text(languageProvider.strings.optionalTag, style: _appText(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF4C4452))),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFF2F4F6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F4F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(12),
                child: TextField(
                  maxLines: null,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: languageProvider.strings.technicianNoteHint,
                    hintStyle: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280), height: 1.5),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: _appText(fontSize: 13, fontWeight: FontWeight.w400, color: const Color(0xFF191C1E)),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(languageProvider.strings.recordedInMutualAuditLog, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                  Text(languageProvider.strings.chars0of120, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickVerificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(languageProvider.strings.quickVerification, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFF2F4F6)),
          ),
          child: Column(
            children: [
              _buildVerificationItem(
                title: languageProvider.strings.approvedRepairWorkComplete,
                icon: Icons.check,
                iconColor: Colors.white,
                iconBgColor: const Color(0xFF006A61),
                status: languageProvider.strings.done,
                statusColor: const Color(0xFF006A61),
                bgColor: const Color(0xFFF2F4F6),
              ),
              const SizedBox(height: 12),
              _buildVerificationItem(
                title: languageProvider.strings.lineTestedLeakFree,
                icon: Icons.check,
                iconColor: Colors.white,
                iconBgColor: const Color(0xFF006A61),
                status: languageProvider.strings.testedStatus,
                statusColor: const Color(0xFF006A61),
                bgColor: const Color(0xFFF2F4F6),
              ),
              const SizedBox(height: 12),
              _buildVerificationItem(
                title: languageProvider.strings.afterServicePhotoDocumented,
                icon: Icons.camera_alt,
                iconColor: Colors.white,
                iconBgColor: const Color(0xFF500088),
                status: languageProvider.strings.requiredTag,
                statusColor: const Color(0xFF500088),
                bgColor: const Color(0xFFF3E8FF), // Light purple bg
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationItem({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String status,
    required Color statusColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 14, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)))),
          const SizedBox(width: 8),
          Text(status, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: statusColor)),
        ],
      ),
    );
  }

  Widget _buildWhatHappensNextSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF90F2E2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, size: 18, color: Color(0xFF006A61)),
              const SizedBox(width: 8),
              Text(languageProvider.strings.whatHappensNext, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            languageProvider.strings.whatHappensNextDesc,
            style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF006A61), height: 1.5),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.shield_outlined, size: 14, color: Color(0xFF006A61)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  languageProvider.strings.escrowReleasesAutomatically,
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61), height: 1.4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomDock() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkerJobSuccessScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF500088),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(languageProvider.strings.submitCompletedJob, style: _appText(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                children: [
                  TextSpan(text: languageProvider.strings.notifiesCustomer),
                  TextSpan(text: languageProvider.strings.amitSharma2, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  TextSpan(text: languageProvider.strings.toInspectReleaseEscrow),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
