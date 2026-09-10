import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class WorkerJobDetailsScreen extends StatelessWidget {
  const WorkerJobDetailsScreen({super.key});

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF4F6F9);
  static const Color greenText = Color(0xFF006A61);

  void _markAsCompleted(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(languageProvider.strings.jobCompleted, style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        content: Text(languageProvider.strings.youHaveSuccessfully, style: GoogleFonts.inter()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(languageProvider.strings.done, style: GoogleFonts.inter(color: primaryPurple, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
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
      backgroundColor: bgGray,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF191C1E)),
        title: Text(
          languageProvider.strings.jobDetails,
          style: GoogleFonts.inter(
            color: const Color(0xFF191C1E),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Card containing Status, Service, Location, Customer
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF1F3F5), width: 1.5),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: Column(
                  children: [
                    // Status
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
                                languageProvider.strings.inProgress,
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
                          languageProvider.strings.started1020AM,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Service
                    Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1DBFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.plumbing_rounded, color: Color(0xFF5B1FA8), size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageProvider.strings.plumbingService,
                                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                languageProvider.strings.pipeLeakRepairTitle,
                                style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B7280), fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1, color: Color(0xFFF1F3F5)),
                    const SizedBox(height: 12),
                    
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
                                languageProvider.strings.sunriseApartments302,
                                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF191C1E)),
                              ),
                              Text(
                                languageProvider.strings.away1km,
                                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: greenText),
                              ),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            foregroundColor: primaryPurple,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(color: Color(0xFFE6E8EA), shape: BoxShape.circle),
                          child: const Icon(Icons.person, color: Color(0xFF6B7280), size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageProvider.strings.priyaSharma,
                                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                              ),
                              Text(
                                languageProvider.strings.customer,
                                style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 14),
                                  const SizedBox(width: 4),
                                  Text(
                                    languageProvider.strings.rating47Jobs32,
                                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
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
                              decoration: const BoxDecoration(color: Color(0xFFF1DBFF), shape: BoxShape.circle),
                              child: IconButton(
                                icon: const Icon(Icons.call_outlined, color: primaryPurple, size: 18),
                                onPressed: () {},
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(color: Color(0xFFF1DBFF), shape: BoxShape.circle),
                              child: IconButton(
                                icon: const Icon(Icons.chat_bubble_outline_rounded, color: primaryPurple, size: 18),
                                onPressed: () {},
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Job Schedule
              Text(
                languageProvider.strings.jobSchedule,
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _buildScheduleItem(Icons.calendar_today_outlined, languageProvider.strings.startTime, languageProvider.strings.time1000AM)),
                        Expanded(child: _buildScheduleItem(Icons.access_time_outlined, languageProvider.strings.endTime, languageProvider.strings.time0100PM)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1DBFF).withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: _buildScheduleItem(Icons.timer_outlined, languageProvider.strings.timeElapsedLabel, languageProvider.strings.time010412, valueColor: primaryPurple)),
                          Expanded(child: _buildScheduleItem(Icons.hourglass_empty_rounded, languageProvider.strings.estimatedDuration, languageProvider.strings.duration3hrs)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Work Details
              Row(
                children: [
                  const Icon(Icons.assignment_outlined, color: primaryPurple, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    languageProvider.strings.workDetails,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBulletPoint(languageProvider.strings.install2CeilingFans),
                    const SizedBox(height: 8),
                    _buildBulletPoint(languageProvider.strings.wiringAndSwitchBoard),
                    const SizedBox(height: 8),
                    _buildBulletPoint(languageProvider.strings.checkPowerSupply),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Customer Notes
              Row(
                children: [
                  const Icon(Icons.sticky_note_2_outlined, color: primaryPurple, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    languageProvider.strings.customerNotes,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: Text(
                  languageProvider.strings.customerNote3,
                  style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4C4452), height: 1.5),
                ),
              ),
              const SizedBox(height: 24),
              
              // Contact Customer
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1DBFF).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF1DBFF)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.phone_rounded, color: primaryPurple, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            languageProvider.strings.contactCustomer,
                            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                          ),
                          Text(
                            languageProvider.strings.phoneNumber1,
                            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryPurple,
                        side: const BorderSide(color: primaryPurple),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.call_outlined, size: 16),
                      label: Text(languageProvider.strings.call, style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Need Help?
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.help_outline_rounded, color: Color(0xFF6B7280), size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            languageProvider.strings.needHelp,
                            style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF191C1E)),
                          ),
                          Text(
                            languageProvider.strings.contactCoordinator,
                            style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF6B7280)),
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      style: TextButton.styleFrom(foregroundColor: primaryPurple),
                      icon: const Icon(Icons.headset_mic_rounded, size: 16),
                      label: Text(languageProvider.strings.callSupport, style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Color(0x0D000000), blurRadius: 16, offset: Offset(0, -3))],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: () => _markAsCompleted(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: Text(
              languageProvider.strings.markAsCompletedButton,
              style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleItem(IconData icon, String title, String value, {Color valueColor = const Color(0xFF191C1E)}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF6B7280), size: 14),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                title,
                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF6B7280)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: valueColor),
        ),
      ],
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6, right: 8),
          child: Icon(Icons.circle, size: 6, color: Color(0xFF6B7280)),
        ),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF4C4452)),
          ),
        ),
      ],
    );
  }
}
