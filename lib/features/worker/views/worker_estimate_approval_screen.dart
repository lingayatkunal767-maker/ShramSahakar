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
                      'Dispatch #8492',
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452)),
                    ),
                    Container(width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                    Text(
                      'Step 1 of 2',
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
                    'Stage 7 of 9 • Customer Sign-off',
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
                _buildStepperItem('₹100 Paid', done: true),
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
                const TextSpan(text: 'The estimate has been dispatched directly to '),
                TextSpan(text: 'Amit Sharma', style: GoogleFonts.ptSerif(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                const TextSpan(text: '\'s resident app and verified SMS. Please wait for their digital sign-off before starting physical repair.'),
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
                      'Sent at 10:30 AM',
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(
                      'Est. 2-5 mins',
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
                        TextSpan(text: 'Federation Rule: ', style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF006F66))),
                        const TextSpan(text: 'Starting physical work prior to digital sign-off voids cooperative dispute protection.'),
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
              'The customer can approve or decline the estimate in one click from their resident app or authorized SMS link.',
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
                            const TextSpan(text: 'You will receive an instant audio chime and the green '),
                            TextSpan(text: '\'Start Service\'', style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF006A61))),
                            const TextSpan(text: ' button will unlock automatically.'),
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
                      Text('If Declined', style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                          children: [
                            const TextSpan(text: 'The job safely closes. The '),
                            TextSpan(text: '₹100 diagnostic fee', style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                            const TextSpan(text: ' is instantly retained and credited to your cooperative guild wallet.'),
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
                      'Kitchen Mixer Tap Repair & Seal Replacement',
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Job ID', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
                  const SizedBox(height: 2),
                  Text('#8492', style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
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
                      Text('Amit Sharma', style: GoogleFonts.ptSerif(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 2),
                      Text('Flat 402, Greenwood Heights, Sector 14', style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildCostRow(languageProvider.strings.laborCharges, 'Standard Overhaul & Tap Cartridge Assembly', '₹250.00'),
          const SizedBox(height: 12),
          _buildCostRow('Materials & Spares', 'Ceramic disc cartridge, silicone washers (x2), PTFE tape', '₹240.00', tag: '3 items'),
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
                    Text('ESTIMATE TOTAL TO APPROVE', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF2D0050))),
                    const SizedBox(height: 4),
                    Text('₹490.00', style: _appText(fontSize: 24, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2)]),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_outlined, size: 14, color: Color(0xFF500088)),
                      const SizedBox(width: 6),
                      Text('Guild Tariff', style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF500088))),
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
                        Text('Visiting & Diagnostic Fee: ₹100.00', style: _appText(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFF006A61), borderRadius: BorderRadius.circular(12)),
                      child: Text('Escrow Secured', style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF005049), height: 1.3),
                    children: [
                      const TextSpan(text: 'Already paid by customer upon dispatch confirmation. It is '),
                      TextSpan(text: 'NOT added to this', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF005049))),
                      const TextSpan(text: ' ₹490 repair bill to avoid double billing.'),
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
                    'Cooperative Fair-Price Guarantee (0% Surge Markup)',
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
                  Text('Inspection Evidence', style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.lock_outline, size: 14, color: Color(0xFF006A61)),
                  const SizedBox(width: 4),
                  Text('Record Locked', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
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
                      Text('Mixer Tap Core Fault', style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
                      const SizedBox(height: 4),
                      Text(
                        'Internal cartridge cracked causing continuous basin dripping. 1 photo and audit log captured at 10:34...',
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
            'Evidence is tamper-proof and shared on the customer\'s portal for warranty validation.',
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
                        'Start Service',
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
                        'Refresh Approval Status',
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
                Text('Checking live for customer response...', style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 12,
              children: [
                _buildFooterAction(Icons.phone_outlined, 'Call\nCustomer', const Color(0xFF500088)),
                Container(width: 4, height: 4, margin: const EdgeInsets.symmetric(horizontal: 4), decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                _buildFooterAction(Icons.mail_outline, 'Resend\nLink', const Color(0xFF4C4452)),
                Container(width: 4, height: 4, margin: const EdgeInsets.symmetric(horizontal: 4), decoration: const BoxDecoration(color: Color(0xFFCFC2D4), shape: BoxShape.circle)),
                _buildFooterAction(Icons.help_outline, 'Guild\nSupport', const Color(0xFFBA1A1A)),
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
