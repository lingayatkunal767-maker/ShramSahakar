import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_active_service_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerEstimateApprovalScreen extends StatefulWidget {
  const WorkerEstimateApprovalScreen({super.key});

  @override
  State<WorkerEstimateApprovalScreen> createState() => _WorkerEstimateApprovalScreenState();
}

class _WorkerEstimateApprovalScreenState extends State<WorkerEstimateApprovalScreen> {
  bool _isApproved = false;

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
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          _buildTimelineTracker(),
                          const SizedBox(height: 16),
                          _buildWaitingStatusCard(),
                          const SizedBox(height: 16),
                          _buildCustomerDecisionGuidanceCard(),
                          const SizedBox(height: 16),
                          _buildEstimateSummaryCard(),
                          const SizedBox(height: 16),
                          _buildInspectionEvidenceCard(),
                          const SizedBox(height: 32),
                          _buildBottomDock(context),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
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
                Text(
                  languageProvider.strings.estimateApproval,
                  style: GoogleFonts.ptSerif(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                ),
                const SizedBox(height: 2),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      languageProvider.strings.dispatch8492Str,
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452)),
                    ),
                    Container(width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                    Text(
                      languageProvider.strings.step1Of2Str,
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF500088)),
                    ),
                  ],
                ),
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
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(color: Color(0xFF6B21A8), shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Text('7', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                  Text(
                    languageProvider.strings.stage7Of9CustomerSignoff,
                    style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFF1DBFF), borderRadius: BorderRadius.circular(12)),
                child: Text(
                  languageProvider.strings.pendingDecision,
                  style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF2D0050)),
                ),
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
                _buildStepperItem(languageProvider.strings.rs100Paid, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.onWayStatus, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.arrivedStatus, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.inspect, done: true),
                _buildStepperDivider(done: true),
                _buildStepperItem(languageProvider.strings.est, active: true),
                _buildStepperDivider(),
                _buildStepperItem(languageProvider.strings.work, pending: true),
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
            color: done ? const Color(0xFF006A61) : active ? const Color(0xFF6B21A8) : const Color(0xFFE6E8EA),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: done
              ? const Icon(Icons.check, size: 14, color: Colors.white)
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
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12), // offset vertically because text is below icon
      color: done ? const Color(0xFF006A61) : const Color(0xFFE6E8EA),
    );
  }

  Widget _buildWaitingStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF9F0FF), Colors.white],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2, offset: const Offset(0, 1))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1DBFF),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2)],
                    ),
                    child: const Icon(Icons.hourglass_top, color: Color(0xFF500088), size: 24),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: const Color(0xFF006A61),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFF1DBFF), borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        languageProvider.strings.pendingCustomerReview,
                        style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF2D0050)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      languageProvider.strings.waitingForApproval,
                      style: GoogleFonts.ptSerif(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              style: _appText(fontSize: 14, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
              children: [
                TextSpan(text: languageProvider.strings.estimateDispatchedDirectly),
                TextSpan(text: languageProvider.strings.amitSharma2, style: GoogleFonts.ptSerif(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                TextSpan(text: languageProvider.strings.residentAppSmsWait),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 4,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.send_outlined, size: 14, color: Color(0xFF500088)),
                    const SizedBox(width: 8),
                    Text(
                      languageProvider.strings.sentAt1030AM,
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(
                      languageProvider.strings.est2to5Mins,
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF006A61)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFE0F8F5).withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.shield_outlined, size: 14, color: Color(0xFF006A61)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF006F66), height: 1.4),
                      children: [
                        TextSpan(text: languageProvider.strings.federationRulePrefix, style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF006F66))),
                        TextSpan(text: languageProvider.strings.startingPhysicalWorkVoids),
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

  Widget _buildCustomerDecisionGuidanceCard() {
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
              Text(
                languageProvider.strings.customerDecisionFlow,
                style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF500088), shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Text(
                    languageProvider.strings.awaitingResponse,
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF500088)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Text(
              languageProvider.strings.customerCanApproveDecline,
              style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.5),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE0F8F5).withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF006A61)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.strings.ifApproved, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                          children: [
                            TextSpan(text: languageProvider.strings.receiveAudioChimeGreen),
                            TextSpan(text: languageProvider.strings.startServiceQuotes, style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                            TextSpan(text: languageProvider.strings.buttonWillUnlockAuto),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.cancel_outlined, size: 16, color: Color(0xFF7E7383)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.strings.ifDeclinedTitle, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                          children: [
                            TextSpan(text: languageProvider.strings.jobSafelyClosesThe),
                            TextSpan(text: languageProvider.strings.rs100DiagnosticFee, style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                            TextSpan(text: languageProvider.strings.isInstantlyRetained),
                          ],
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

  Widget _buildEstimateSummaryCard() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.plumbing, size: 16, color: Color(0xFF500088)),
                        const SizedBox(width: 8),
                        Text(
                          languageProvider.strings.plumbingService,
                          style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      languageProvider.strings.kitchenMixerRepairSeal,
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(languageProvider.strings.jobIdTitle, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
                  const SizedBox(height: 2),
                  Text(languageProvider.strings.id8492, style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(color: Color(0xFFECEEF0), shape: BoxShape.circle),
                  child: const Icon(Icons.person_outline, size: 16, color: Color(0xFF500088)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.strings.amitSharma2, style: GoogleFonts.ptSerif(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 2),
                      Text(languageProvider.strings.flat402GreenwoodSector14, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildCostRow(languageProvider.strings.laborCharges, languageProvider.strings.stdOverhaulTapCartridge, languageProvider.strings.rs250_00),
          const SizedBox(height: 12),
          _buildCostRow(languageProvider.strings.materialsSpares, languageProvider.strings.ceramicDiscSilicone, languageProvider.strings.rs240_00, tag: languageProvider.strings.threeItemsTag),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF9F0FF), borderRadius: BorderRadius.circular(12)),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 8,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(languageProvider.strings.estimateTotalToApprove, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF2D0050))),
                    const SizedBox(height: 4),
                    Text(languageProvider.strings.rs490, style: _appText(fontSize: 24, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2)]),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_outlined, size: 14, color: Color(0xFF500088)),
                      const SizedBox(width: 6),
                      Text(languageProvider.strings.guildTariff, style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF500088))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE0F8F5).withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 8,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(Icons.check_circle, size: 14, color: Color(0xFF006A61)),
                        const SizedBox(width: 6),
                        Text(languageProvider.strings.visitingDiagnosticFee100, style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFF006A61), borderRadius: BorderRadius.circular(12)),
                      child: Text(languageProvider.strings.escrowSecured, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF005049), height: 1.3),
                    children: [
                      TextSpan(text: languageProvider.strings.alreadyPaidByCustomer),
                      TextSpan(text: languageProvider.strings.notAddedToThis, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF005049))),
                      TextSpan(text: languageProvider.strings.rs490RepairBillAvoidDouble),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Icon(Icons.verified_outlined, size: 14, color: Color(0xFF006A61)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    languageProvider.strings.coopFairPrice0Surge,
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCostRow(String title, String subtitle, String amount, {String? tag}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(title, style: _appText(fontSize: 14, fontWeight: FontWeight.w400, color: const Color(0xFF191C1E))),
                  if (tag != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFECEEF0), borderRadius: BorderRadius.circular(4)),
                      child: Text(tag, style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF4C4452))),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
            ],
          ),
        ),
        Text(amount, style: _appText(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
      ],
    );
  }

  Widget _buildInspectionEvidenceCard() {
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.camera_alt_outlined, size: 16, color: Color(0xFF500088)),
                  const SizedBox(width: 8),
                  Text(languageProvider.strings.inspectionEvidenceTitle, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.lock_outline, size: 14, color: Color(0xFF006A61)),
                  const SizedBox(width: 4),
                  Text(languageProvider.strings.recordLocked, style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF2F4F6), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.image, size: 32, color: Colors.grey),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(languageProvider.strings.mixerTapCoreFault, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 4),
                      Text(
                        languageProvider.strings.internalCartridgeCracked,
                        style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            languageProvider.strings.evidenceTamperProof,
            style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomDock(BuildContext context) {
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
              height: 48,
              child: _isApproved
                  ? ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WorkerActiveServiceScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF006A61),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        languageProvider.strings.startServiceBtn,
                        style: _appText(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _isApproved = true;
                        });
                      },
                      icon: const Icon(Icons.refresh, color: Color(0xFF500088), size: 18),
                      label: Text(
                        languageProvider.strings.refreshApprovalStatus,
                        style: _appText(fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE6E8EA),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF500088), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(languageProvider.strings.checkingLiveResponse, style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 12,
              children: [
                _buildFooterAction(Icons.phone_outlined, languageProvider.strings.callCustomer, const Color(0xFF500088)),
                Container(width: 4, height: 4, margin: const EdgeInsets.symmetric(horizontal: 4), decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                _buildFooterAction(Icons.mail_outline, languageProvider.strings.resendLink, const Color(0xFF4C4452)),
                Container(width: 4, height: 4, margin: const EdgeInsets.symmetric(horizontal: 4), decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                _buildFooterAction(Icons.help_outline, languageProvider.strings.guildSupport, const Color(0xFFBA1A1A)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterAction(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: color, height: 1.2),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
