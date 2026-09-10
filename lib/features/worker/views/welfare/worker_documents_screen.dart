import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../l10n/language_provider.dart';
import '../../../../l10n/worker_strings.dart';

class WorkerDocumentsScreen extends StatelessWidget {
  const WorkerDocumentsScreen({super.key});

  static const Color primaryPurple = Color(0xFF5B1FA8);
  static const Color bgGray = Color(0xFFF9FAFB);
  static const Color textDark = Color(0xFF191C1E);
  static const Color textGray = Color(0xFF6B7280);
  static const Color cardShadow = Color(0x0A000000);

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
          languageProvider.strings.documents,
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
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.schemeDocuments,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.viewDownloadSchemeDocs,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: textGray,
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    _buildDocumentItem(
                      icon: Icons.picture_as_pdf_rounded,
                      title: s.applicationForm,
                      subtitle: s.pdf245kb,
                      onDownload: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentItem(
                      icon: Icons.picture_as_pdf_rounded,
                      title: s.approvalLetter,
                      subtitle: s.pdf160kb,
                      onDownload: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentItem(
                      icon: Icons.image_rounded,
                      title: s.idProof,
                      subtitle: s.img1_2mb,
                      onDownload: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentItem(
                      icon: Icons.picture_as_pdf_rounded,
                      title: s.bankAccountDetails,
                      subtitle: s.pdf98kb,
                      onDownload: () {},
                    ),
                  ],
                ),
              ),
            ),
            
            // Back to Welfare Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: cardShadow, blurRadius: 16, offset: Offset(0, -4))],
              ),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    // Pop to root (Home) which handles welfare state or pop all modals
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: primaryPurple, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    s.backToWelfare,
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: primaryPurple),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onDownload,
  }) {
    final s = languageProvider.strings;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        boxShadow: const [BoxShadow(color: cardShadow, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFEE2E2), // Light red for PDF icon background
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFFDC2626), size: 24), // Red icon color
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: textGray,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF1DBFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              s.download,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: primaryPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
