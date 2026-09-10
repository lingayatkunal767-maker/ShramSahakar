import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../l10n/language_provider.dart';
import '../../../../l10n/worker_strings.dart';

class WorkerSchemeDetailsScreen extends StatelessWidget {
  const WorkerSchemeDetailsScreen({super.key});

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF9FAFB);
  static const Color textDark = Color(0xFF191C1E);
  static const Color textGray = Color(0xFF6B7280);
  static const Color successGreen = Color(0xFF059669);
  static const Color successBg = Color(0xFFD1FAE5);
  static const Color cardShadow = Color(0x0A000000);

  void _showApplicationSuccessModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: successBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded, color: successGreen, size: 40),
              ),
              const SizedBox(height: 20),
              Text(
                languageProvider.strings.applicationRequestSent,
                style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textDark),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Your request has been forwarded to the cooperative office. An administrator will process your application shortly.',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w400, color: textGray, height: 1.4),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close dialog
                    Navigator.pop(context); // Go back to Schemes tab
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    languageProvider.strings.gotIt,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          languageProvider.strings.schemeDetails,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textDark,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Scheme Header
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1DBFF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.health_and_safety_rounded, color: primaryPurple, size: 32),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageProvider.strings.ayushmanName,
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: textDark,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Health insurance up to ₹5 lakh',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: textGray,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: successBg,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.verified_rounded, color: successGreen, size: 14),
                                    const SizedBox(width: 4),
                                    Text(
                                      languageProvider.strings.active,
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: successGreen,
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
                    const SizedBox(height: 32),
                    
                    // Overview
                    Text(
                      languageProvider.strings.overview,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Provides health insurance coverage of up to ₹5 lakh per family per year for secondary and tertiary hospitalization.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF4C4452),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Key Features
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildFeatureItem(Icons.security_rounded, languageProvider.strings.coverage, 'Up to ₹5,00,000')),
                        Expanded(child: _buildFeatureItem(Icons.family_restroom_rounded, languageProvider.strings.family, 'All family members')),
                        Expanded(child: _buildFeatureItem(Icons.local_hospital_rounded, languageProvider.strings.hospitals, 'Network hospitals')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Apply Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: cardShadow, blurRadius: 16, offset: Offset(0, -4))],
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _showApplicationSuccessModal(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    languageProvider.strings.applyNow,
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: primaryPurple, size: 24),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: textDark),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400, color: textGray, height: 1.3),
        ),
      ],
    );
  }
}
