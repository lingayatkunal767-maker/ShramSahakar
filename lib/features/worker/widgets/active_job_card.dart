import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';

class ActiveJobCard extends StatelessWidget {
  final String status;
  final String startedTime;
  final IconData serviceIcon;
  final String serviceName;
  final String serviceDesc;
  final String address;
  final String distance;
  final String customerName;
  final double rating;
  final int totalJobs;
  final String startTime;
  final String endTime;
  final String timeElapsed;
  final String customerNote;
  final String workDetailsPreview;
  final VoidCallback onViewDetails;
  final VoidCallback onMap;
  final VoidCallback onCall;
  final VoidCallback onChat;

  const ActiveJobCard({
    super.key,
    required this.status,
    required this.startedTime,
    required this.serviceIcon,
    required this.serviceName,
    required this.serviceDesc,
    required this.address,
    required this.distance,
    required this.customerName,
    required this.rating,
    required this.totalJobs,
    required this.startTime,
    required this.endTime,
    required this.timeElapsed,
    required this.customerNote,
    required this.workDetailsPreview,
    required this.onViewDetails,
    required this.onMap,
    required this.onCall,
    required this.onChat,
  });

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenText = Color(0xFF006A61);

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
          // Header: Status + Started Time
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFDF6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_rounded, color: greenText, size: 12),
                    const SizedBox(width: 6),
                    Text(
                      status,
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
                'Started · $startedTime',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Service Info
          Row(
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
                label: Text('Map', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700)),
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
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFE6E8EA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Color(0xFF6B7280), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerName,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF191C1E),
                      ),
                    ),
                    Text(
                      languageProvider.strings.customer,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 14),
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
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1DBFF),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.call_outlined, color: primaryPurple, size: 18),
                      onPressed: onCall,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1DBFF),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.chat_bubble_outline_rounded, color: primaryPurple, size: 18),
                      onPressed: onChat,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Job Schedule
          Row(
            children: [
              Expanded(
                child: _buildScheduleItem(Icons.calendar_today_outlined, languageProvider.strings.startTime, startTime),
              ),
              Expanded(
                child: _buildScheduleItem(Icons.access_time_outlined, languageProvider.strings.endTime, endTime),
              ),
              Expanded(
                child: _buildScheduleItem(Icons.timer_outlined, languageProvider.strings.timeElapsedLabel, timeElapsed, isGreen: true),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Customer Note
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline_rounded, color: Color(0xFF6B7280), size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  customerNote,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF4C4452),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Work Details Expandable Area
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgGray,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(Icons.assignment_outlined, color: Color(0xFF6B7280), size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Work Details',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        workDetailsPreview,
                        style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Color(0xFF9CA3AF), size: 20),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          // View Job Details Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onViewDetails,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPurple,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    languageProvider.strings.viewJobDetails,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(IconData icon, String title, String value, {bool isGreen = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: isGreen ? greenText : const Color(0xFF6B7280), size: 12),
            const SizedBox(width: 4),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isGreen ? greenText : const Color(0xFF191C1E),
          ),
        ),
      ],
    );
  }
}
