import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';

class CompletedJobCard extends StatelessWidget {
  final String dateText;
  final IconData serviceIcon;
  final String serviceName;
  final String serviceDesc;
  final String finalPrice;
  final String address;
  final String distance;
  final String customerName;
  final double rating;
  final int totalJobs;
  final String totalTime;
  final String materialsCost;
  final String serviceCharge;
  final String paymentReceivedText;
  final String paymentMethodText;
  final VoidCallback onViewDetails;
  final VoidCallback onMap;

  const CompletedJobCard({
    super.key,
    required this.dateText,
    required this.serviceIcon,
    required this.serviceName,
    required this.serviceDesc,
    required this.finalPrice,
    required this.address,
    required this.distance,
    required this.customerName,
    required this.rating,
    required this.totalJobs,
    required this.totalTime,
    required this.materialsCost,
    required this.serviceCharge,
    required this.paymentReceivedText,
    required this.paymentMethodText,
    required this.onViewDetails,
    required this.onMap,
  });

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenText = Color(0xFF006A61);
  static const Color greenBadge = Color(0xFFDCFDF6);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F3F5), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Status + Date Time
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: greenBadge,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_rounded, color: greenText, size: 12),
                    const SizedBox(width: 6),
                    Text(
                      languageProvider.strings.statusCompleted,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: greenText,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                dateText,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Service Info + Final Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(serviceIcon, color: primaryPurple, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      serviceName,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      serviceDesc,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF6B7280),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    finalPrice,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: greenText,
                    ),
                  ),
                  Text(
                    '(Paid)',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: greenText,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Location
          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: primaryPurple, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      address,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Text(
                      '$distance away',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: greenText,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onMap,
                style: TextButton.styleFrom(
                  foregroundColor: primaryPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.directions_outlined, size: 16),
                label: Text(languageProvider.strings.viewMap, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF1F3F5)),
          const SizedBox(height: 12),
          
          // Customer Profile
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFFE6E8EA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Color(0xFF6B7280), size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerName,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Customer • ',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                        const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 12),
                        const SizedBox(width: 4),
                        Text(
                          '$rating ($totalJobs jobs)',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Financial Breakdown
          Row(
            children: [
              Expanded(
                child: _buildBreakdownItem('Total Time', totalTime),
              ),
              Expanded(
                child: _buildBreakdownItem(languageProvider.strings.materials, materialsCost),
              ),
              Expanded(
                child: _buildBreakdownItem('Service Charge', serviceCharge),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Payment Received Banner
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: greenBadge.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: greenBadge),
            ),
            child: Row(
              children: [
                const Icon(Icons.receipt_long_outlined, color: greenText, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            languageProvider.strings.paymentReceived,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF191C1E),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            paymentReceivedText,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: greenText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        paymentMethodText,
                        style: GoogleFonts.inter(
                          fontSize: 11,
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
          
          // View Details Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onViewDetails,
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryPurple,
                side: const BorderSide(color: primaryPurple, width: 1),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                languageProvider.strings.viewDetails,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191C1E),
          ),
        ),
      ],
    );
  }
}
