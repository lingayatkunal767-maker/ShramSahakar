import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../l10n/language_provider.dart';
import 'worker_login_screen.dart';
import 'worker_personal_details_screen.dart';

class WorkerMembershipVerificationScreen extends StatefulWidget {
  const WorkerMembershipVerificationScreen({super.key});

  @override
  State<WorkerMembershipVerificationScreen> createState() => _WorkerMembershipVerificationScreenState();
}

class _WorkerMembershipVerificationScreenState extends State<WorkerMembershipVerificationScreen> {
  final _idController = TextEditingController();
  final _societyController = TextEditingController();

  @override
  void dispose() {
    _idController.dispose();
    _societyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color purpleColor = Color(0xFF6B21A8);
    const Color bgColor = Color(0xFFFAFAFC);
    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final strings = languageProvider.authStrings;
        return Scaffold(
          backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: purpleColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.sync, color: Colors.white, size: 14),
            ),
            const SizedBox(width: 8),
            Text(
              strings.services,
              style: GoogleFonts.inter(
                color: const Color(0xFF111827),
                fontWeight: FontWeight.w800,
                fontSize: 16,
                letterSpacing: 1,
              ),
            ),
            Text(
              strings.servicePro.split(' ').last,
              style: GoogleFonts.inter(
                color: purpleColor,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.verifyYourMembership,
                style: GoogleFonts.ptSerif(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                strings.enterExistingMembership,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: const Color(0xFF4B5563),
                  height: 1.5,
                ),
              ),
              
              const SizedBox(height: 32),
              
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            strings.membershipDetails,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF6B7280),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6EE7B7).withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            strings.officialLedger,
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF047857),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // ID Field
                    RichText(
                      text: TextSpan(
                        text: strings.membershipId,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF111827),
                        ),
                        children: [
                          TextSpan(
                            text: '*',
                            style: GoogleFonts.inter(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _idController,
                      style: GoogleFonts.inter(fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'SOC-45821',
                        hintStyle: GoogleFonts.inter(color: const Color(0xFF6B7280)),
                        prefixIcon: const Icon(Icons.badge_outlined, color: Color(0xFF6B7280), size: 22),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.cancel_outlined, color: Color(0xFF9CA3AF), size: 20),
                          onPressed: () => _idController.clear(),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F4F6),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Society Field
                    RichText(
                      text: TextSpan(
                        text: strings.cooperativeSociety,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF111827),
                        ),
                        children: [
                          TextSpan(
                            text: '*',
                            style: GoogleFonts.inter(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _societyController,
                      style: GoogleFonts.inter(fontSize: 15),
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: 'Satara Labour Cooperative Society',
                        hintStyle: GoogleFonts.inter(color: const Color(0xFF111827)),
                        prefixIcon: const Icon(Icons.domain, color: Color(0xFF6B7280), size: 22),
                        suffixIcon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
                        filled: true,
                        fillColor: const Color(0xFFF3F4F6),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Info Note
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.verified_user, color: Color(0xFF047857), size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            strings.membershipMatched,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: const Color(0xFF4B5563),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkerPersonalDetailsScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: purpleColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      strings.verifyMembership,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    strings.alreadyHaveAccountTitle,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WorkerLoginScreen()),
                      );
                    },
                    child: Text(
                      strings.login,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: purpleColor,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Help footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.help_outline, color: Color(0xFF6B7280), size: 16),
                  const SizedBox(width: 6),
                  Text(
                    strings.needHelpMembershipId,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
      }
    );
  }
}
