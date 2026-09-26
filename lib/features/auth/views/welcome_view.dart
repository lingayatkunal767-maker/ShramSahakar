import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/language_provider.dart';
import 'language_screen.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF381498); 
    const Color primaryGreen = Color(0xFF00916E); 
    const Color textDark = Color(0xFF1F2937); 
    const Color textMedium = Color(0xFF6B7280);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: languageProvider,
          builder: (context, _) {
            final strings = languageProvider.authStrings;
            return Column(
              children: [
            const Spacer(flex: 1),
            const Spacer(flex: 2),
            // New Logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Image.asset(
                'assets/images/shramsahakar_logo_new.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Text(
                    'Logo image missing',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red),
                  );
                },
              ),
            ),
            const Spacer(flex: 2),
            
            // Title Text
            Text(
              strings.trustedServices,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: textDark,
                height: 1.3,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Subtext
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                strings.welcomeSubtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: textMedium,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            const Spacer(flex: 3),
            
            // Get Started Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LanguageScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        strings.getStarted,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
            
            const Spacer(flex: 1),
            
            // Bottom Wavy Background
            SizedBox(
              height: 100,
              width: double.infinity,
              child: CustomPaint(
                painter: BottomWavesPainter(),
              ),
            ),
          ],
        );
      },
    ),
  ),
);
  }
}

class BottomWavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Green wave (right/bottom)
    final paintGreen = Paint()
      ..color = const Color(0xFF8CE4CA).withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;
      
    final pathGreen = Path();
    pathGreen.moveTo(0, size.height * 0.8);
    pathGreen.quadraticBezierTo(
        size.width * 0.4, size.height * 0.3, size.width, size.height * 0.5);
    pathGreen.lineTo(size.width, size.height);
    pathGreen.lineTo(0, size.height);
    pathGreen.close();
    canvas.drawPath(pathGreen, paintGreen);

    // Purple wave (left/bottom)
    final paintPurple = Paint()
      ..color = const Color(0xFFD6C1F7).withValues(alpha: 0.8)
      ..style = PaintingStyle.fill;
      
    final pathPurple = Path();
    pathPurple.moveTo(0, size.height * 0.4);
    pathPurple.quadraticBezierTo(
        size.width * 0.3, size.height * 0.9, size.width * 0.6, size.height);
    pathPurple.lineTo(0, size.height);
    pathPurple.close();
    canvas.drawPath(pathPurple, paintPurple);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
