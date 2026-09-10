import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_estimate_approval_screen.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerEstimateScreen extends StatefulWidget {
  const WorkerEstimateScreen({super.key});

  @override
  State<WorkerEstimateScreen> createState() => _WorkerEstimateScreenState();
}

class _WorkerEstimateScreenState extends State<WorkerEstimateScreen> {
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
                    _buildTimelineCard(),
                    const SizedBox(height: 16),
                    _buildCustomerJobCard(),
                    const SizedBox(height: 24),
                    _buildLabourCostSection(),
                    const SizedBox(height: 24),
                    _buildMaterialsSection(),
                    const SizedBox(height: 24),
                    _buildVisitingChargeSection(),
                    const SizedBox(height: 24),
                    _buildCostSummarySection(),
                    const SizedBox(height: 24),
                    _buildApprovalProtocolSection(),
                    const SizedBox(height: 32),
                    _buildBottomDock(context),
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
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      languageProvider.strings.serviceEstimate,
                      style: GoogleFonts.ptSerif(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        languageProvider.strings.draft,
                        style: _appText(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF4B5563),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Dispatch #8492 • Step 2 of 2',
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
                child: RichText(
                  text: TextSpan(
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                    children: [
                      TextSpan(
                        text: 'Stage 6 of 9 • ',
                        style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF6B21A8)),
                      ),
                      TextSpan(text: languageProvider.strings.estimatePrepared),
                    ],
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF5EEAD4), // Teal accent
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(color: Color(0xFF0F766E), shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      languageProvider.strings.actionNeeded,
                      style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF0F766E)),
                    ),
                  ],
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
              _buildTimelineDot(active: true, icon: Icons.receipt_long),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '7'),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '8'),
              _buildTimelineLine(done: false),
              _buildTimelineDot(done: false, number: '9'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Stage 1-5 Done',
                style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
              ),
              Text(
                'Now: Estimate Ready',
                style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF6B21A8)),
              ),
              Text(
                'Next: Approval',
                style: _appText(fontSize: 9, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFDF4FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, size: 16, color: Color(0xFF6B21A8)),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF4C4452),
                        height: 1.4,
                      ),
                      children: [
                        const TextSpan(text: 'Inspection complete. Review transparent rate card estimate before sending to '),
                        TextSpan(
                          text: 'Amit Sharma',
                          style: GoogleFonts.ptSerif(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                        ),
                        const TextSpan(text: ' for digital sign-off.'),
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

  Widget _buildTimelineDot({bool done = false, bool active = false, String? number, IconData? icon}) {
    if (done) {
      return Container(
        width: 18,
        height: 18,
        decoration: const BoxDecoration(
          color: Color(0xFF006A61),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 12, color: Colors.white),
      );
    }
    if (active) {
      return Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: Color(0xFF6B21A8),
          shape: BoxShape.circle,
        ),
        child: Icon(icon ?? Icons.list, size: 12, color: Colors.white),
      );
    }
    return Container(
      width: 18,
      height: 18,
      decoration: const BoxDecoration(
        color: Color(0xFFF3F4F6),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          number ?? '',
          style: _appText(fontSize: 9, fontWeight: FontWeight.w600, color: const Color(0xFF9CA3AF)),
        ),
      ),
    );
  }

  Widget _buildTimelineLine({bool done = false}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        color: done ? const Color(0xFF006A61) : const Color(0xFFF3F4F6),
      ),
    );
  }

  Widget _buildCustomerJobCard() {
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
                  color: Color(0xFFFDF4FF),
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
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            languageProvider.strings.urgent,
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
                      'Kitchen Mixer Tap Repair',
                      style: _appText(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.verified, size: 18, color: Color(0xFF006A61)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.person_outline, size: 14, color: Color(0xFF6B7280)),
              const SizedBox(width: 8),
              Flexible(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      'Amit Sharma',
                      style: GoogleFonts.ptSerif(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF4C4452)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F8F5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        languageProvider.strings.verifiedMember,
                        style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF6B7280)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Flat 402, Greenwood Heights, Satara Central',
                  style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 4,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline, size: 14, color: Color(0xFF006A61)),
                    const SizedBox(width: 6),
                    Text(
                      'Inspection Record Locked',
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF006A61)),
                    ),
                  ],
                ),
                Text(
                  '2 Photos Attached',
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF9CA3AF)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabourCostSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              languageProvider.strings.laborCost,
              style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                languageProvider.strings.fixedRate,
                style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF4C4452)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          languageProvider.strings.standardTaskWage,
          style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280)),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9D5FF), // Light purple
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '#PL-REP-204',
                      style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF6B21A8)),
                    ),
                  ),
                  Text(
                    'Standard Overhaul',
                    style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Kitchen Mixer Tap Repair & Spindle Replacement',
                      style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E), height: 1.4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '₹250',
                    style: _appText(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'Disassembly, cartridge seating, valve re-alignment',
                      style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280), height: 1.4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.edit, size: 12, color: Color(0xFF6B21A8)),
                      const SizedBox(width: 4),
                      Text(
                        languageProvider.strings.edit,
                        style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF6B21A8)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text(
                  languageProvider.strings.materials,
                  style: _appText(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5EEAD4), // Teal
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Co-op Verified',
                    style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF0F766E)),
                  ),
                ),
              ],
            ),
            Text(
              '3 items added',
              style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildMaterialRow(
          title: 'Tap Washer (Heavy Duty - 1/2 inch)',
          qty: '1 pc',
          code: '#WSH-12',
          price: '₹35',
        ),
        const SizedBox(height: 16),
        _buildMaterialRow(
          title: 'Ceramic Disc Cartridge (35mm)',
          qty: '1 pc',
          code: '#CRT-35',
          price: '₹180',
        ),
        const SizedBox(height: 16),
        _buildMaterialRow(
          title: 'Teflon Thread Seal Tape',
          qty: '1 roll',
          code: '#TFL-01',
          price: '₹25',
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.add_circle_outline, size: 16, color: Color(0xFF500088)),
              const SizedBox(width: 8),
              Text(
                'Add Federation Verified Part',
                style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF500088)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialRow({required String title, required String qty, required String code, required String price}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: _appText(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF191C1E)),
              ),
              const SizedBox(height: 4),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Qty: $qty • ',
                    style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280)),
                  ),
                  Text(
                    'Co-op Stock Code $code',
                    style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              price,
              style: _appText(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.close, size: 16, color: Color(0xFF9CA3AF)),
          ],
        ),
      ],
    );
  }

  Widget _buildVisitingChargeSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F8F5), // Light teal
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFF5EEAD4),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield_outlined, size: 14, color: Color(0xFF0F766E)),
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
                        'Visiting Charge — ₹100',
                        style: _appText(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F766E), // Dark green
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Secured',
                        style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Already settled by customer into Co-op Escrow',
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF006A61)),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                    children: [
                      const TextSpan(text: 'This ₹100 covered travel and diagnostic time, it is '),
                      TextSpan(text: 'not added again', style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                      const TextSpan(text: ' to this service bill. Disbursed according to union dispatch rules.'),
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

  Widget _buildCostSummarySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Cost Summary',
              style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
            ),
            Text(
              'Rate ID: #RT-SAT-2024',
              style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF6B21A8)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildCostRow('Labour Wage (1 task)', '₹250.00'),
        const SizedBox(height: 12),
        _buildCostRow('Materials Subtotal (3 items)', '₹240.00'),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Cooperative Guarantee Fee',
              style: _appText(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF006A61)),
            ),
            Text(
              '₹0.00 (Included)',
              style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(color: Color(0xFFF3F4F6), thickness: 1, height: 1),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languageProvider.strings.totalEstimate,
                  style: GoogleFonts.ptSerif(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Payable upon work completion',
                  style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280)),
                ),
              ],
            ),
            Text(
              '₹490',
              style: _appText(fontSize: 32, fontWeight: FontWeight.w800, color: const Color(0xFF500088)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF006A61)),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Federation Fair-Price Certified',
                    style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF006A61)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'No platform commission surge, customer convenience markups, or algorithmic penalties.',
                    style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCostRow(String title, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
        ),
        Text(
          amount,
          style: _appText(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)),
        ),
      ],
    );
  }

  Widget _buildApprovalProtocolSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.gavel, size: 16, color: Color(0xFF500088)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Approval Protocol Required',
                  style: _appText(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Amit Sharma must confirm digitally before physical repair begins. Upon approval, the 90-day cooperative workmanship warranty initiates automatically.',
                  style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452), height: 1.4),
                ),
              ],
            ),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF3F4F6),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        "Save Draft",
                        style: _appText(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WorkerEstimateApprovalScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6B21A8),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Send Estimate",
                            style: _appText(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, size: 16, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "Instant SMS and WhatsApp sign-off link sent directly to customer.",
              style: _appText(fontSize: 10, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
