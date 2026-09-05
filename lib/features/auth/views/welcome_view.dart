import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'language_screen.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF281198); // Matches the deep blue/purple in button
    const Color primaryGreen = Color(0xFF15803D); 
    const Color textDark = Color(0xFF111827); 
    const Color textMedium = Color(0xFF4B5563);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
            const Spacer(flex: 2),
            // Logo Image
            Image.asset(
              'assets/images/coopserve_logo.jpg',
              height: 120,
              width: 120,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 120,
                  width: 120,
                  child: Icon(Icons.handshake, size: 80, color: primaryPurple),
                );
              },
            ),
            const SizedBox(height: 10),
            // Brand Name "CoopServe"
            RichText(
              text: TextSpan(
                style: GoogleFonts.inter(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
                children: const [
                  TextSpan(
                    text: 'Coop',
                    style: TextStyle(color: primaryPurple),
                  ),
                  TextSpan(
                    text: 'Serve',
                    style: TextStyle(color: primaryGreen),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Subtitle
            Text(
              'Trusted Services.\nStronger Cooperatives.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: textDark,
                height: 1.4,
              ),
            ),
            const Spacer(flex: 3),
            
            // Workers Illustration
            Expanded(
              flex: 8,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Image.asset(
                  'assets/images/coopserve_workers.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[100],
                      alignment: Alignment.center,
                      child: const Text('Illustration goes here'),
                    );
                  },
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
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Footer Text
            Text(
              'Powering cooperative workers\nand communities',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: textMedium,
                height: 1.4,
              ),
            ),
            
            const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          );
          },
        ),
      ),
    );
  }
}
