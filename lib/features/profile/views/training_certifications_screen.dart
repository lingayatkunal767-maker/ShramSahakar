import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/language_provider.dart';
import '../../../l10n/worker_strings.dart';

class TrainingCertificationsScreen extends StatefulWidget {
  const TrainingCertificationsScreen({super.key});

  @override
  State<TrainingCertificationsScreen> createState() => _TrainingCertificationsScreenState();
}

class _TrainingCertificationsScreenState extends State<TrainingCertificationsScreen> {
  static const Color primaryPurple = Color(0xFF6B21A8);
  static const Color lightPurple = Color(0xFFF3E8FF);
  static const Color bgGray = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGray = Color(0xFF64748B);
  static const Color greenColor = Color(0xFF059669);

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
        iconTheme: const IconThemeData(color: textDark),
        title: Text(
          s.trainingCertificationsTitle,
          style: GoogleFonts.inter(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(s.myCertifications),
              const SizedBox(height: 12),
              _buildMyCertifications(),
              const SizedBox(height: 24),
              _buildSectionTitle(s.ongoingWorkshops),
              const SizedBox(height: 12),
              _buildOngoingWorkshops(),
              const SizedBox(height: 24),
              _buildSectionTitle(s.recommendedTraining),
              const SizedBox(height: 12),
              _buildRecommendedTraining(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: textGray,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildMyCertifications() {
    return Column(
      children: [
        _buildCertificateCard(
          title: s.level2PlumbingBadge,
          issueDate: languageProvider.strings.issueDate('12 Aug 2024'),
          icon: Icons.verified,
          iconColor: greenColor,
        ),
        const SizedBox(height: 12),
        _buildCertificateCard(
          title: s.safetyStandards2026,
          issueDate: languageProvider.strings.issueDate('05 Jan 2025'),
          icon: Icons.shield_rounded,
          iconColor: const Color(0xFF2563EB),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => _showAddCertificateDialog(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: primaryPurple.withOpacity(0.3), width: 1.5, style: BorderStyle.solid),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_circle_outline_rounded, color: primaryPurple, size: 20),
                const SizedBox(width: 8),
                Text(
                  s.addNewCertificate,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: primaryPurple,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCertificateCard({required String title, required String issueDate, required IconData icon, required Color iconColor}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  issueDate,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: textGray,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.download_rounded, color: textGray.withOpacity(0.5), size: 20),
        ],
      ),
    );
  }

  Widget _buildOngoingWorkshops() {
    return Column(
      children: [
        _buildWorkshopCard(
          title: s.advancedPlumbing,
          subtitle: languageProvider.strings.instructorNextClass('Amit Sharma', '20 Aug'),
          completed: 2,
          total: 4,
          icon: Icons.build_circle_rounded,
        ),
        const SizedBox(height: 12),
        _buildWorkshopCard(
          title: s.customerService101,
          subtitle: languageProvider.strings.instructorNextClass('Neha Gupta', '22 Aug'),
          completed: 1,
          total: 3,
          icon: Icons.support_agent_rounded,
        ),
      ],
    );
  }

  Widget _buildWorkshopCard({
    required String title,
    required String subtitle,
    required int completed,
    required int total,
    required IconData icon,
  }) {
    double progress = completed / total;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 8, offset: Offset(0, 2))],
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFFD97706), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: textGray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation<Color>(primaryPurple),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                s.sessionsCompleted(completed, total),
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textGray,
                ),
              ),
              Text(languageProvider.customerStrings.progress100toint,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: primaryPurple,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedTraining() {
    return Column(
      children: [
        _buildRecommendedTrainingCard(
          title: languageProvider.strings.smartHomeDevicesTitle,
          description: languageProvider.strings.smartHomeDevicesDesc,
          benefit: languageProvider.strings.hourlyRateBoost("15%"),
          duration: languageProvider.strings.durationWeeks("2"),
          icon: Icons.home_repair_service_rounded,
        ),
        const SizedBox(height: 12),
        _buildRecommendedTrainingCard(
          title: languageProvider.strings.greenEnergyTitle,
          description: languageProvider.strings.greenEnergyDesc,
          benefit: languageProvider.strings.premiumGuildAccess,
          duration: languageProvider.strings.durationWeeks("4"),
          icon: Icons.solar_power_rounded,
        ),
        const SizedBox(height: 12),
        _buildRecommendedTrainingCard(
          title: languageProvider.strings.advancedElectricalTitle,
          description: languageProvider.strings.advancedElectricalDesc,
          benefit: languageProvider.strings.hourlyRateBoost("10%"),
          duration: languageProvider.strings.durationWeek("1"),
          icon: Icons.electrical_services_rounded,
        ),
      ],
    );
  }

  Widget _buildRecommendedTrainingCard({
    required String title,
    required String description,
    required String benefit,
    required String duration,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightPurple,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryPurple.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: primaryPurple, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: primaryPurple,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.schedule_rounded, size: 14, color: primaryPurple.withOpacity(0.7)),
                        const SizedBox(width: 4),
                        Text(
                          duration,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primaryPurple.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: textDark.withOpacity(0.8),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: greenColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up_rounded, color: greenColor, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      benefit,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: greenColor,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  minimumSize: const Size(90, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: Text(
                  languageProvider.strings.enroll,
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddCertificateDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            top: 24,
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.uploadCertificate,
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: bgGray,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.upload_file_rounded, color: textGray, size: 40),
                    const SizedBox(height: 12),
                    Text(
                      s.selectFile,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: primaryPurple,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    s.submit,
                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
