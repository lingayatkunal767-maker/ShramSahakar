import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'signup_screen.dart';
import 'login_screen.dart';
import 'worker_login_screen.dart';
import '../../../l10n/language_provider.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF5B42DF);
    const Color primaryGreen = Color(0xFF0F8C58);
    const Color bgWhite = Color(0xFFFAFAFC);

    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final strings = languageProvider.authStrings;
        return Scaffold(
      backgroundColor: bgWhite,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Spacer(flex: 1),

            // Header Logo section
            Image.asset(
              'assets/images/shramsahakar_logo_new.png',
              height: 130, // Optimized height
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'Logo image missing',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.red),
                );
              },
            ),

            const Spacer(flex: 1),

            // Welcome Text
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: -20,
                  top: -10,
                  child: Transform.rotate(
                    angle: -0.5,
                    child: Container(
                        width: 12,
                        height: 4,
                        decoration: BoxDecoration(
                            color: primaryPurple.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(2))),
                  ),
                ),
                Positioned(
                  right: -24,
                  top: -15,
                  child: Transform.rotate(
                    angle: 0.5,
                    child: Container(
                        width: 12,
                        height: 4,
                        decoration: BoxDecoration(
                            color: primaryPurple.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(2))),
                  ),
                ),
                Text(
                  strings.welcomeGreeting,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              strings.chooseRoleToGetStarted,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
            ),

            const Spacer(flex: 2),

            // Cards Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // Customer Card
                  _buildPremiumRoleCard(
                    context,
                    title: strings.customer,
                    description: strings.customerRoleDesc,
                    icon: Icons.person_rounded,
                    primaryColor: primaryPurple,
                    lightColor: const Color(0xFFEEECFC),
                    role: 'customer',
                  ),

                  const SizedBox(height: 20),

                  // Worker Card
                  _buildPremiumRoleCard(
                    context,
                    title: strings.worker,
                    description: strings.workerRoleDesc,
                    icon: Icons.home_repair_service_rounded,
                    primaryColor: primaryGreen,
                    lightColor: const Color(0xFFE8F6ED),
                    role: 'worker',
                  ),
                ],
              ),
            ),

            const Spacer(flex: 2),

            // Bottom Badges Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: _buildFooterBadge(Icons.verified_rounded,
                            strings.trustedPlatform, primaryPurple)),
                    Container(
                        width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                    Expanded(
                        child: _buildFooterBadge(Icons.lock_rounded,
                            strings.secureSafe, primaryPurple)),
                    Container(
                        width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                    Expanded(
                        child: _buildFooterBadge(Icons.groups_rounded,
                            'Community\nDriven', primaryPurple)),
                  ],
                ),
              ),
            ),

            const Spacer(flex: 2),

            // Bottom Wave
            SizedBox(
              height: 40,
              width: double.infinity,
              child: CustomPaint(
                painter: BottomWavesPainter(),
              ),
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildPremiumRoleCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color primaryColor,
    required Color lightColor,
    required String role,
  }) {
    return GestureDetector(
      onTap: () {
        if (role == 'worker') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const WorkerLoginScreen(),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border:
              Border.all(color: lightColor.withValues(alpha: 0.5), width: 2),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              // Icon Container
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: lightColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: primaryColor, size: 32),
              ),
              const SizedBox(width: 20),

              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: const Color(0xFF64748B),
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Arrow Indicator
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooterBadge(IconData icon, String text, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color.withValues(alpha: 0.8), size: 20),
        const SizedBox(height: 6),
        Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF475569),
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

// Simple wave painter for the bottom
class BottomWavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE8F6ED)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.5);

    path.quadraticBezierTo(
        size.width * 0.25, 0, size.width * 0.5, size.height * 0.3);
    path.quadraticBezierTo(
        size.width * 0.75, size.height * 0.6, size.width, size.height * 0.1);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
