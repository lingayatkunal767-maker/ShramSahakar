import 'package:flutter/material.dart';

import '../../../l10n/customer_strings.dart';
import '../../../l10n/language_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class BulkBookingRejectEstimationScreen extends StatefulWidget {
  const BulkBookingRejectEstimationScreen({super.key});

  @override
  State<BulkBookingRejectEstimationScreen> createState() => _BulkBookingRejectEstimationScreenState();
}

class _BulkBookingRejectEstimationScreenState extends State<BulkBookingRejectEstimationScreen> {
  int _selectedReasonIndex = 0;



  @override
  Widget build(BuildContext context) {

    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = CustomerStrings.of(languageProvider.lang);
        return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 8.0,
          bottom: 32.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(s),
            const SizedBox(height: 24),
            _buildAlertCard(s),
            const SizedBox(height: 24),
            _buildRequestSummary(s),
            const SizedBox(height: 24),
            _buildReasonSection(s),
            const SizedBox(height: 24),
            _buildInfoNote(s),
            const SizedBox(height: 32),
            _buildActionButtons(context, s),
          ],
        ),
      ),
        );
      },
    );
  }

  Widget _buildHeader(CustomerStrings s) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.rejectEstimationTitle,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1C003D), // Deep Purple
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.pleaseLetUsKnowTheReason,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF6B7280),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: Align(
            alignment: Alignment.centerRight,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Base background shape
                Container(
                  width: 60,
                  height: 30,
                  margin: const EdgeInsets.only(top: 40),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9D5FF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                // Clipboard mock
                Container(
                  width: 50,
                  height: 65,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF1C003D), width: 2),
                    borderRadius: BorderRadius.circular(6),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 4,
                        width: 20,
                        margin: const EdgeInsets.only(top: 4, bottom: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1C003D),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEF4444), // Red circle
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, color: Colors.white, size: 16),
                      ),
                      const Spacer(),
                      Container(height: 2, width: 30, color: const Color(0xFFD8B4FE)),
                      const SizedBox(height: 4),
                      Container(height: 2, width: 20, color: const Color(0xFFD8B4FE)),
                      const SizedBox(height: 6),
                    ],
                  ),
                ),
                // Pen mock
                Positioned(
                  right: -10,
                  bottom: -5,
                  child: Transform.rotate(
                    angle: -0.5,
                    child: Container(
                      width: 10,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C003D),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          width: 4,
                          height: 4,
                          color: Colors.white,
                          margin: const EdgeInsets.only(top: 2),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAlertCard(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF), // Light purple bg
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDE9FE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1C003D), width: 1.5),
            ),
            child: const Icon(Icons.warning_amber_rounded, color: Color(0xFF1C003D), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.estimationRejected,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1C003D),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.estimationSentBack,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                s.requestId,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                s.reqPrefix,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1C003D),
                ),
              ),
              Text(
                s.reqSuffix,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1C003D),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRequestSummary(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.requestSummary,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 24),
          _buildSummaryItem(
            icon: Icons.business,
            title: s.cooperativeSociety,
            value: s.sevaShramCooperativeSocietyMultiline,
          ),
          const SizedBox(height: 16),
          _buildSummaryItem(
            icon: Icons.home_rounded,
            title: s.selectWorkPurpose,
            value: s.householdWork,
          ),
          const SizedBox(height: 16),
          _buildSummaryItem(
            icon: Icons.business_center_outlined,
            title: s.servicesRequested,
            value: s.plumbingElectricianCarpenterMultiline,
            subtitle: s.threeServices,
          ),
          const SizedBox(height: 16),
          _buildSummaryItem(
            icon: Icons.group_outlined,
            title: s.workerArrangement,
            value: s.iWillSelectTheNumberOfWorkers,
            subtitle: s.totalWorkers18,
          ),
          const SizedBox(height: 16),
          _buildSummaryItem(
            icon: Icons.calendar_today_outlined,
            title: s.preferredDateSectionTitle,
            value: s.date20May10to1,
          ),
          const SizedBox(height: 16),
          _buildSummaryItem(
            icon: Icons.location_on_outlined,
            title: s.workLocation,
            value: s.puneAddressMultiline,
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFE5E7EB)),
          const SizedBox(height: 16),
          _buildAmountRow(Icons.description_outlined, s.totalEstimation, s.rupee53000, const Color(0xFF111827)),
          const SizedBox(height: 12),
          _buildAmountRow(Icons.account_balance_wallet_outlined, s.advancePaid25, s.rupee13250, const Color(0xFF10B981)),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF7E22CE), size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: const Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF111827),
                  height: 1.4,
                ),
                textAlign: TextAlign.right,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAmountRow(IconData icon, String title, String amount, Color amountColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF7E22CE), size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: const Color(0xFF4B5563),
            ),
          ),
        ),
        Text(
          amount,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: amountColor,
          ),
        ),
      ],
    );
  }

  Widget _buildReasonSection(CustomerStrings s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.reasonForRejection,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          s.pleaseSelectAReason,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...[
                s.estimationTooHigh,
                s.someServicesNotRequired,
                s.materialCostIsTooHigh,
                s.workerCountIsMoreThanRequired,
                s.needChangesInServicesOrWorkers,
                s.otherPleaseSpecify,
              ].asMap().entries.map((entry) {
                final int idx = entry.key;
                final String reason = entry.value;
                final isSelected = _selectedReasonIndex == idx;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedReasonIndex = idx;
                      });
                    },
                    child: Row(
                      children: [
                        Icon(
                          isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                          color: isSelected ? const Color(0xFF1C003D) : const Color(0xFFD1D5DB),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          reason,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected ? const Color(0xFF111827) : const Color(0xFF4B5563),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              Text(
                s.additionalCommentsOptional,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: TextField(
                  maxLines: 4,
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF111827)),
                  decoration: InputDecoration(
                    hintText: s.writeYourCommentsHere,
                    hintStyle: GoogleFonts.inter(color: const Color(0xFF9CA3AF), fontSize: 13),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  s.zeroBy300,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoNote(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF1C003D), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              s.yourFeedbackWillHelp,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFF4B5563),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, CustomerStrings s) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF1C003D)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cancel_outlined, color: Color(0xFF1C003D), size: 18),
                  const SizedBox(width: 8),
                  Text(
                    s.cancel,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1C003D),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: ElevatedButton(
            onPressed: () {
              // Submit Rejection
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1C003D), // Deep Purple
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.send_outlined, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    s.submitRejection,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
