import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/customer_strings.dart';
import 'advance_payment_screen.dart';
import 'bulk_booking_reject_estimation_screen.dart';

class FinalEstimationScreen extends StatelessWidget {
  const FinalEstimationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final s = languageProvider.customerStrings;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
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
                const SizedBox(height: 32),
                Text(
                  s.estimationDetails,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 16),
                _buildLabourCostCard(s),
                const SizedBox(height: 16),
                _buildMaterialCostCard(s),
                const SizedBox(height: 16),
                _buildOtherChargesCard(s),
                const SizedBox(height: 24),
                _buildGrandTotalCard(s),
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
                s.finalEstimationReceived,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1C003D),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.finalEstimationReceivedSubtitle,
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
            alignment: Alignment.topRight,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 20,
                  margin: const EdgeInsets.only(top: 50),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9D5FF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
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
                      const Icon(Icons.language, color: Color(0xFF1C003D), size: 16),
                      const SizedBox(height: 6),
                      Container(height: 2, width: 30, color: const Color(0xFFD8B4FE)),
                      const SizedBox(height: 4),
                      Container(height: 2, width: 30, color: const Color(0xFFD8B4FE)),
                      const SizedBox(height: 4),
                      Container(height: 2, width: 20, color: const Color(0xFFD8B4FE)),
                    ],
                  ),
                ),
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C003D),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(Icons.calculate, color: Colors.white, size: 20),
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
        color: const Color(0xFFF5F3FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDE9FE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none, color: Color(0xFF1C003D), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.estimationIsReady,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.reviewAndAcceptOrReject,
                  style: GoogleFonts.inter(
                    fontSize: 12,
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
                'REQ-250520-00123',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF4C1D95),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                s.requestSummary,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              Text(
                s.viewDetails,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF4C1D95),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSummaryItem(
            icon: Icons.business,
            title: s.cooperativensociety,
            value: s.sevaShramSociety,
          ),
          const SizedBox(height: 20),
          _buildSummaryItem(
            icon: Icons.home_rounded,
            title: s.workPurpose,
            value: s.purposeHouseholdWork,
          ),
          const SizedBox(height: 20),
          _buildSummaryItem(
            icon: Icons.business_center_outlined,
            title: s.servicesnrequested,
            value: s.plumbingElectricianCarpenter,
            subtitle: s.services3,
          ),
          const SizedBox(height: 20),
          _buildSummaryItem(
            icon: Icons.group_outlined,
            title: s.workernarrangement,
            value: s.iWillSelectWorkers,
            subtitle: s.totalWorkers18,
          ),
          const SizedBox(height: 20),
          _buildSummaryItem(
            icon: Icons.calendar_today_outlined,
            title: s.preferredDateNtime,
            value: s.preferredDateValue,
          ),
          const SizedBox(height: 20),
          _buildSummaryItem(
            icon: Icons.location_on_outlined,
            title: s.worknlocation,
            value: s.workLocationAddress,
          ),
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

  Widget _buildLabourCostCard(CustomerStrings s) {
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
              children: [
                const Icon(Icons.person_outline, color: Color(0xFF4C1D95), size: 20),
                const SizedBox(width: 8),
                Text(
                  s.labourCostSection,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFFF9FAFB),
            child: Row(
              children: [
                Expanded(flex: 2, child: _tableHeader(s.serviceHeaderLabel)),
                Expanded(flex: 1, child: Center(child: _tableHeader(s.workersHeaderLabel))),
                Expanded(flex: 2, child: Center(child: _tableHeader(s.ratePerWorkerDay))),
                Expanded(flex: 1, child: Center(child: _tableHeader(s.daysHeaderLabel))),
                Expanded(flex: 2, child: Align(alignment: Alignment.centerRight, child: _tableHeader(s.totalRupeeHeader))),
              ],
            ),
          ),
          _labourRow('Plumbing', '5', '₹800', '2', '₹8,000'),
          _labourRow('Electrician', '10', '₹750', '2', '₹15,000'),
          _labourRow('Carpenter', '3', '₹850', '3', '₹7,650'),
          _buildTotalRow(s.totalLabourCost, '₹30,650'),
        ],
      ),
    );
  }

  Widget _buildMaterialCostCard(CustomerStrings s) {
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
              children: [
                const Icon(Icons.inventory_2_outlined, color: Color(0xFF4C1D95), size: 20),
                const SizedBox(width: 8),
                Text(
                  s.materialCostSection,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFFF9FAFB),
            child: Row(
              children: [
                Expanded(flex: 3, child: _tableHeader(s.materialItemHeader)),
                Expanded(flex: 3, child: _tableHeader(s.descriptionHeader)),
                Expanded(flex: 2, child: Align(alignment: Alignment.centerRight, child: _tableHeader(s.estimatedCostHeader))),
              ],
            ),
          ),
          _materialRow(s.pvcPipesFittings, s.pipesJointsElbows, '₹6,500'),
          _materialRow(s.electricalWiresAccessories, s.wiresSwitchesMCB, '₹7,800'),
          _materialRow(s.woodHardware, s.plywoodNailsScrews, '₹5,200'),
          _buildTotalRow(s.totalMaterialCost, '₹19,500'),
        ],
      ),
    );
  }

  Widget _buildOtherChargesCard(CustomerStrings s) {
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
              children: [
                const Icon(Icons.local_shipping_outlined, color: Color(0xFF4C1D95), size: 20),
                const SizedBox(width: 8),
                Text(
                  s.otherChargesSection,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF4C1D95),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(s.transportationLogistics, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                Text('₹1,500', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4).copyWith(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(s.societyServiceCharge, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
                Text('₹1,350', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF4B5563))),
              ],
            ),
          ),
          _buildTotalRow(s.totalOtherCharges, '₹2,850'),
        ],
      ),
    );
  }

  Widget _buildGrandTotalCard(CustomerStrings s) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3E8FF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFEDE9FE)),
            ),
            child: const Icon(Icons.calculate_outlined, color: Color(0xFF4C1D95), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.totalEstimationA,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    Text(
                      '₹53,000',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        s.advancePayment25,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF4C1D95),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '₹13,250',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF4C1D95),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: List.generate(
                    40,
                    (index) => Expanded(
                      child: Container(
                        height: 1,
                        color: index % 2 == 0 ? const Color(0xFFD8B4FE) : Colors.transparent,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        s.balanceAmountAfterWork,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF4B5563),
                          height: 1.3,
                        ),
                      ),
                    ),
                    Text(
                      '₹39,750',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 8,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF4C1D95),
        letterSpacing: 0.5,
      ),
      textAlign: text.contains('TOTAL') || text.contains('COST') || text.contains('₹') ? TextAlign.right : (text.contains('RATE') || text.contains('WORKERS') || text.contains('DAYS') ? TextAlign.center : TextAlign.left),
    );
  }

  Widget _labourRow(String service, String workers, String rate, String days, String total) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(service, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF111827)))),
          Expanded(flex: 1, child: Center(child: Text(workers, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563))))),
          Expanded(flex: 2, child: Center(child: Text(rate, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563))))),
          Expanded(flex: 1, child: Center(child: Text(days, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF4B5563))))),
          Expanded(flex: 2, child: Align(alignment: Alignment.centerRight, child: Text(total, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF111827))))),
        ],
      ),
    );
  }

  Widget _materialRow(String item, String desc, String cost) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: Text(item, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF111827), height: 1.4))),
          Expanded(flex: 3, child: Text(desc, style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF6B7280), height: 1.4))),
          Expanded(flex: 2, child: Align(alignment: Alignment.centerRight, child: Text(cost, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF111827))))),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String title, String amount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFFAF5FF),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF4C1D95),
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF4C1D95),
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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BulkBookingRejectEstimationScreen()),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFDC2626)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                s.rejectLabel,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFDC2626),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdvancePaymentScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1C003D),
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
                  Text(
                    s.acceptAndProceed,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
