import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_complete_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerActiveServiceScreen extends StatefulWidget {
  const WorkerActiveServiceScreen({super.key});

  @override
  State<WorkerActiveServiceScreen> createState() => _WorkerActiveServiceScreenState();
}

class _WorkerActiveServiceScreenState extends State<WorkerActiveServiceScreen> {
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
    final s = languageProvider.strings;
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
                    const SizedBox(height: 8),
                    _buildTimelineTracker(),
                    const SizedBox(height: 16),
                    _buildServiceStartedBanner(),
                    const SizedBox(height: 16),
                    _buildEstimateSummaryMiniCard(),
                    const SizedBox(height: 16),
                    _buildWorkProgressSection(),
                    const SizedBox(height: 16),
                    _buildServiceEvidenceSection(),
                    const SizedBox(height: 16),
                    _buildSmartWorkerAssistanceCard(),
                    const SizedBox(height: 16),
                    _buildCustomerContactCard(),
                    const SizedBox(height: 32),
                    _buildActionFooter(),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: Color(0xFFECEEF0), shape: BoxShape.circle),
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
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(languageProvider.strings.dispatch8492, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
                    Container(width: 3, height: 3, decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                    Text(languageProvider.strings.activeService, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                  ],
                ),
                const SizedBox(height: 2),
                Text(languageProvider.strings.serviceInProgress, style: GoogleFonts.ptSerif(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: const Color(0xFF86F2E4), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text(languageProvider.strings.liveStatus, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: Color(0xFFECEEF0), shape: BoxShape.circle),
            child: const Icon(Icons.more_vert, size: 20, color: Color(0xFF191C1E)),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineTracker() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2, offset: const Offset(0, 1))],
      ),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Color(0xFF500088), shape: BoxShape.rectangle),
                  ),
                  Text(languageProvider.strings.stage8Of11, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFF1DBFF), borderRadius: BorderRadius.circular(12)),
                child: Text(languageProvider.strings.activeExecution, style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF500088))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildStepperItem(languageProvider.strings.request, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.paid, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.onWayStatus, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.arrivedStatus, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.inspect, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(s.estm, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.work, active: true),
                _buildStepperDivider(),
                _buildStepperItem(languageProvider.strings.done, pending: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepperItem(String label, {bool done = false, bool active = false, bool pending = false}) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: done ? const Color(0xFF89F5E7) : active ? const Color(0xFF6B21A8) : const Color(0xFFE6E8EA),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: done
              ? const Icon(Icons.check, size: 14, color: Color(0xFF006A61))
              : active
                  ? Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))
                  : null,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: _appText(
            fontSize: 10,
            fontWeight: active ? FontWeight.w700 : FontWeight.w400,
            color: active ? const Color(0xFF500088) : const Color(0xFF4C4452),
          ),
        ),
      ],
    );
  }

  Widget _buildStepperDivider({bool done = false}) {
    return Container(
      width: 12,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
      color: done ? const Color(0xFF89F5E7) : const Color(0xFFE6E8EA),
    );
  }

  Widget _buildServiceStartedBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F8F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: const Color(0xFF006A61), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.verified, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(languageProvider.strings.serviceStartedMsg, style: _appText(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF005049))),
                    const SizedBox(height: 4),
                    Text(
                      languageProvider.strings.serviceStartedDesc,
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF005049), height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.access_time, size: 14, color: Color(0xFF005049)),
                  const SizedBox(width: 6),
                  Text(languageProvider.strings.startedAtTime, style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF005049))),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.timer_outlined, size: 12, color: Color(0xFF006A61)),
                    const SizedBox(width: 4),
                    Text(languageProvider.strings.minsElapsed18, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstimateSummaryMiniCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2, offset: const Offset(0, 1))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFECEEF0), borderRadius: BorderRadius.circular(4)),
                child: Text(languageProvider.strings.plumbingServiceCap, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFF89F5E7), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_outline, size: 12, color: Color(0xFF006A61)),
                    const SizedBox(width: 4),
                    Text(languageProvider.strings.estimateApproved, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(color: Color(0xFFECEEF0), shape: BoxShape.circle),
                child: const Icon(Icons.person, color: Colors.grey),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(languageProvider.strings.amitSharma, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: const Color(0xFFFFF9C4), borderRadius: BorderRadius.circular(4)),
                          child: Row(
                            children: [
                              const Icon(Icons.star, size: 10, color: Color(0xFFF59E0B)),
                              const SizedBox(width: 4),
                              Text('4.9', style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF78350F))),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(languageProvider.strings.addressGreenwood, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE5E7EB))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(languageProvider.strings.authorizedTask, style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280))),
                          const SizedBox(height: 4),
                          Text(languageProvider.strings.taskMixerTapRepair, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(languageProvider.strings.approvedTotalTitle, style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280))),
                        const SizedBox(height: 4),
                        Text('₹490.00', style: _appText(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 4,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.lock_outline, size: 12, color: Color(0xFF006A61)),
                        const SizedBox(width: 4),
                        Text(languageProvider.strings.lockedTariffCoopVerified, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                      ],
                    ),
                    Text(languageProvider.strings.escrowSecured, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, size: 14, color: Color(0xFF006A61)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  languageProvider.strings.visitingChargeEscrowNote,
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWorkProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.strings.workProgressTitle, style: GoogleFonts.ptSerif(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  const SizedBox(height: 4),
                  Text(languageProvider.strings.followGuildStandard, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(languageProvider.strings.completed1Of4, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
          ],
        ),
        const SizedBox(height: 12),
        _buildTaskItem(languageProvider.strings.inspectProblemValve, done: true, time: languageProvider.strings.completedAtTime),
        const SizedBox(height: 8),
        _buildTaskItem(languageProvider.strings.completeApprovedRepair, subtitle: languageProvider.strings.guildSpecTorque),
        const SizedBox(height: 8),
        _buildTaskItem(languageProvider.strings.testCompletedWork, subtitle: languageProvider.strings.mandatoryPressureCheck),
        const SizedBox(height: 8),
        _buildTaskItem(languageProvider.strings.confirmCustomerSatisfaction, subtitle: languageProvider.strings.wipeSinkBay),
      ],
    );
  }

  Widget _buildTaskItem(String title, {bool done = false, String? subtitle, String? time}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: done ? const Color(0xFF500088) : Colors.white,
              border: Border.all(color: done ? const Color(0xFF500088) : const Color(0xFF9CA3AF), width: 1.5),
              borderRadius: BorderRadius.circular(4),
            ),
            child: done ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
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
                    fontWeight: FontWeight.w500,
                    color: done ? const Color(0xFF4C4452) : const Color(0xFF191C1E),
                    fontStyle: done ? FontStyle.italic : FontStyle.normal,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(subtitle, style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280))),
                ],
                if (time != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.check, size: 10, color: Color(0xFF006A61)),
                      const SizedBox(width: 4),
                      Text(time, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceEvidenceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.strings.serviceEvidenceTitle, style: GoogleFonts.ptSerif(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  const SizedBox(height: 4),
                  Text(languageProvider.strings.tamperproofPhotosFor90day, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(color: Color(0xFFE0F8F5), shape: BoxShape.circle),
              child: const Icon(Icons.verified_user_outlined, size: 16, color: Color(0xFF006A61)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 175,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    const Positioned.fill(child: Center(child: Icon(Icons.image, size: 40, color: Colors.grey))),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check, size: 10, color: Color(0xFF006A61)),
                            const SizedBox(width: 4),
                            Text(languageProvider.strings.before, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(8)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(languageProvider.strings.recordedTime1028, style: _appText(fontSize: 9, fontWeight: FontWeight.w600, color: Colors.white)),
                            const SizedBox(height: 2),
                            Text(languageProvider.strings.baseSealSeepage, style: _appText(fontSize: 9, fontWeight: FontWeight.w400, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 175,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(color: Color(0xFFF1DBFF), shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt_outlined, color: Color(0xFF500088)),
                    ),
                    const SizedBox(height: 12),
                    Text(languageProvider.strings.afterPhotoTitle, style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        languageProvider.strings.recordCompletedWorkPhoto,
                        style: _appText(fontSize: 9, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.3),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(color: const Color(0xFF500088), borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add, size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(languageProvider.strings.addPhotoTitle, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSmartWorkerAssistanceCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F0FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: const Color(0xFF500088), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.tips_and_updates, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(languageProvider.strings.smartWorkerAssistanceTitle, style: GoogleFonts.ptSerif(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                const SizedBox(height: 2),
                Text(
                  languageProvider.strings.getContextualHelpText,
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Text(languageProvider.strings.assistButton, style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerContactCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(languageProvider.strings.customerContactTitle, style: GoogleFonts.ptSerif(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFE0F8F5), borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, size: 10, color: Color(0xFF006A61)),
                  const SizedBox(width: 4),
                  Text(languageProvider.strings.privateMaskedTitle, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 44,
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.chat_bubble_outline, size: 16, color: Color(0xFF500088)),
                    const SizedBox(width: 8),
                    Text(languageProvider.strings.messageTitle, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 44,
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.call_outlined, size: 16, color: Color(0xFF006A61)),
                    const SizedBox(width: 8),
                    Text(languageProvider.strings.callVoipTitle, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          languageProvider.strings.privatePhoneProtectedInfo,
          style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildActionFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF2F4F6), width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WorkerCompleteScreen()),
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
                    Text(languageProvider.strings.completeServiceBtn, style: _appText(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              languageProvider.strings.finishOnlyAfterApproved,
              style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
