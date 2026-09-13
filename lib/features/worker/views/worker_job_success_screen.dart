import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sih_app/features/home/views/worker_home_screen.dart'; // To navigate home
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerJobSuccessScreen extends StatelessWidget {
  const WorkerJobSuccessScreen({super.key});

  TextStyle _appText({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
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
    final s = languageProvider.strings;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildSuccessBanner(context),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildJobSummaryCard(),
                    const SizedBox(height: 16),
                    _buildYourEarningsCard(),
                    const SizedBox(height: 16),
                    _buildCustomerPaymentCard(),
                    const SizedBox(height: 16),
                    _buildJobEvidenceCard(),
                    const SizedBox(height: 32),
                    _buildActionButtons(context),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(
        color: Color(0xFF006A61), // Dark teal
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Color(0xFF006A61), size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageProvider.strings.jobCompletedSuccessfully,
                      style: GoogleFonts.ptSerif(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      languageProvider.strings.submissionNote,
                      style: _appText(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.9),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildJobSummaryCard() {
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
              Row(
                children: [
                  const Icon(Icons.assignment_outlined, size: 16, color: Color(0xFF500088)),
                  const SizedBox(width: 8),
                  Text(
                    languageProvider.strings.jobSummary,
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452), letterSpacing: 0.5),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF90F2E2), // Teal color
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: Color(0xFF006A61), shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Text(languageProvider.strings.completed, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF006A61))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSummaryRow(icon: Icons.build_outlined, label: s.serviceLabel, value: languageProvider.strings.plumbingService),
          const SizedBox(height: 12),
          _buildSummaryRow(icon: Icons.person_outline, label: languageProvider.strings.customer, value: s.amitSharma, isBoldValue: true),
          const SizedBox(height: 12),
          _buildSummaryRow(icon: Icons.calendar_today_outlined, label: s.dateLabel, value: languageProvider.strings.today),
          const SizedBox(height: 12),
          _buildSummaryRow(icon: Icons.verified_outlined, label: languageProvider.strings.status, value: languageProvider.strings.completed, valueColor: const Color(0xFF006A61)),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF2F4F6), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.strings.approvedServiceAmount, style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
              Text('₹490.00', style: _appText(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow({required IconData icon, required String label, required String value, bool isBoldValue = false, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: const Color(0xFF6B7280)),
            const SizedBox(width: 8),
            Text(label, style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
          ],
        ),
        Text(
          value,
          style: _appText(
            fontSize: 12,
            fontWeight: isBoldValue ? FontWeight.w700 : FontWeight.w600,
            color: valueColor ?? const Color(0xFF191C1E),
          ),
        ),
      ],
    );
  }

  Widget _buildYourEarningsCard() {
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
              Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined, size: 18, color: Color(0xFF500088)),
                  const SizedBox(width: 8),
                  Text(languageProvider.strings.yourEarnings, style: GoogleFonts.ptSerif(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF), // Light purple
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.gavel_outlined, size: 10, color: Color(0xFF500088)),
                    const SizedBox(width: 4),
                    Text(languageProvider.strings.guildRate, style: _appText(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF500088))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.strings.labourEarnings, style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
              Text('₹390.00', style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(languageProvider.strings.materialAmount, style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
                  const SizedBox(height: 2),
                  Text(languageProvider.strings.reimbursement, style: _appText(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF006A61))),
                ],
              ),
              Text('₹0.00', style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.strings.visitingCharge, style: _appText(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFF4C4452))),
              Text('₹100.00', style: _appText(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E))),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF2F4F6), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageProvider.strings.totalJobValue, style: _appText(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
              Text('₹490.00', style: _appText(fontSize: 24, fontWeight: FontWeight.w800, color: const Color(0xFF500088))),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFE6F4EA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_user_outlined, size: 14, color: Color(0xFF006A61)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    s.rateFollowsFederation,
                    style: _appText(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF006A61)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerPaymentCard() {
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
                    const Icon(Icons.account_balance_wallet, size: 18, color: Color(0xFF191C1E)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        languageProvider.strings.customerPayment, 
                        style: GoogleFonts.ptSerif(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB), // Gray
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.schedule, size: 10, color: Color(0xFF4C4452)),
                    const SizedBox(width: 4),
                    Text(languageProvider.strings.processingPending, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            s.paymentStatusUpdatedHere,
            style: _appText(fontSize: 11, fontWeight: FontWeight.w400, color: const Color(0xFF6B7280), height: 1.4),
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.check_circle_outline, size: 18, color: Color(0xFF006A61)),
                  const SizedBox(width: 8),
                  Text(languageProvider.strings.jobEvidence, style: GoogleFonts.ptSerif(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E))),
                  const SizedBox(width: 4),
                  const Icon(Icons.check, size: 16, color: Color(0xFF191C1E)), // Extra check based on mockup
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB), // Gray
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(s.pendingCompleted, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: const Color(0xFF4C4452))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(languageProvider.strings.before, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F4F6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(child: Text(s.beforeServicePhoto, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)))),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF006A61),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.check, size: 10, color: Colors.white),
                                  const SizedBox(width: 4),
                                  Text(languageProvider.strings.after, style: _appText(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Color(0xFF006A61),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, size: 10, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F4F6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(child: Text(s.afterServicePhoto, style: _appText(fontSize: 10, fontWeight: FontWeight.w600, color: const Color(0xFF191C1E)))),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // Navigate to jobs tab on home screen
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const WorkerHomeScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.assignment_outlined, size: 18),
            label: Text(s.viewMyJobs, style: _appText(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF500088),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // Action for earnings
            },
            icon: const Icon(Icons.account_balance, size: 18, color: Color(0xFF500088)),
            label: Text(s.viewEarningsCard, style: _appText(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF500088))),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF500088),
              side: BorderSide.none, // Transparent border since it's just white with purple text
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }
}
