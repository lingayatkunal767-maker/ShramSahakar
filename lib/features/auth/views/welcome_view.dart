import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
        child: Column(
          children: [
            const Spacer(flex: 1),
            // Logo Icon
            // Logo Image
            Image.asset(
              'assets/images/app_logo.png',
              height: 140, // Adjust height as needed
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Text(
                  'Logo image missing\\n(assets/images/app_logo.png)',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.red),
                );
              },
            ),
            const SizedBox(height: 8),
            // Brand Name "ShramSahakar"
            RichText(
              text: TextSpan(
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
                children: const [
                  TextSpan(
                    text: 'Shram',
                    style: TextStyle(color: Color(0xFF00916E)), // primaryGreen
                  ),
                  TextSpan(
                    text: 'Sahakar',
                    style: TextStyle(color: Color(0xFF381498)), // primaryPurple
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            // Tagline
            Text(
              'People • Services • Stronger Together',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF4B5563),
              ),
            ),
            
            const Spacer(flex: 2),
            
            // Workers Illustration
            Expanded(
              flex: 12,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Image.asset(
                  'assets/images/coopserve_workers.jpg', // Placeholder for the actual image
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_outlined, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 8),
                          Text('Illustration Placeholder', style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 12)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const Spacer(flex: 2),
            
            // Title Text
            Text(
              'Trusted Services.\nStronger Communities.',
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
                'Connect with verified workers and\nget your household & community\nservices done with ease.',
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
                        'Get Started',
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
      ..color = const Color(0xFF8CE4CA).withOpacity(0.6)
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
      ..color = const Color(0xFFD6C1F7).withOpacity(0.8)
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
