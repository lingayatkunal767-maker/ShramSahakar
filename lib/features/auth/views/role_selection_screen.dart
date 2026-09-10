import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'signup_screen.dart';
import 'worker_membership_verification_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color purpleColor = Color(0xFF5B42DF);
    const Color greenColor = Color(0xFF0F8C58);
    const Color bgWhite = Color(0xFFFAFAFC);
    
    return Scaffold(
      backgroundColor: bgWhite,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Spacer(flex: 1),
            
            // Header Logo section
            Image.asset(
              'assets/images/app_logo.png',
              height: 100, // Adjust height to make it properly visible without blur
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
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
                children: const [
                  TextSpan(text: 'Shram', style: TextStyle(color: Color(0xFF00916E))), // green
                  TextSpan(text: 'Sahakar', style: TextStyle(color: Color(0xFF381498))), // purple
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'People • Services • Stronger Together',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF64748B),
              ),
            ),
            
            const Spacer(flex: 2),
            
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
                    child: Container(width: 12, height: 4, decoration: BoxDecoration(color: purpleColor.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2))),
                  ),
                ),
                Positioned(
                  right: -24,
                  top: -15,
                  child: Transform.rotate(
                    angle: 0.5,
                    child: Container(width: 12, height: 4, decoration: BoxDecoration(color: purpleColor.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2))),
                  ),
                ),
                Text(
                  'Welcome! 👋',
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Choose your role to get started',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
            ),
            
            const Spacer(flex: 2),
            
            // Cards Section
            Expanded(
              flex: 22,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // Customer Card
                    Expanded(
                      child: _buildRoleCard(
                        context,
                        title: 'Customer',
                        description: 'Book services, manage your\nneeds easily',
                        imagePath: 'assets/images/onboarding_customer.jpg',
                        iconBg: const Color(0xFFEEECFC),
                        iconColor: purpleColor,
                        titleIcon: Icons.person,
                        primaryColor: purpleColor,
                        role: 'customer',
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Worker Card
                    Expanded(
                      child: _buildRoleCard(
                        context,
                        title: 'Worker',
                        description: 'Find jobs, grow your skills,\nearn better',
                        imagePath: 'assets/images/onboarding_worker.jpg',
                        iconBg: const Color(0xFFE8F6ED),
                        iconColor: greenColor,
                        titleIcon: Icons.work,
                        primaryColor: greenColor,
                        role: 'worker',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(flex: 2),
            
            // Bottom Badges Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildFooterBadge(Icons.verified, 'Trusted\nPlatform', purpleColor),
                    Container(width: 1, height: 30, color: const Color(0xFFE2E8F0)),
                    _buildFooterBadge(Icons.lock, 'Secure &\nSafe', purpleColor),
                    Container(width: 1, height: 30, color: const Color(0xFFE2E8F0)),
                    _buildFooterBadge(Icons.people, 'Community\nDriven', purpleColor),
                  ],
                ),
              ),
            ),
            
            const Spacer(flex: 1),
            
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
  }

  Widget _buildRoleCard(
    BuildContext context, {
    required String title,
    required String description,
    required String imagePath,
    required Color iconBg,
    required Color iconColor,
    required IconData titleIcon,
    required Color primaryColor,
    required String role,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left Side Image
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFF8FAFC),
                        child: Icon(Icons.image_outlined, size: 40, color: iconColor.withValues(alpha: 0.3)),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          
          // Right Side Content
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon + Title
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: iconBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(titleIcon, color: iconColor, size: 22),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          title,
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF0F172A),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Description
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        description,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF64748B),
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  
                  // Button
                  SizedBox(
                    width: double.infinity,
                    height: 48, // Increased height for a large, easily clickable button
                    child: ElevatedButton(
                      onPressed: () {
                        if (role == 'worker') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WorkerMembershipVerificationScreen(),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(selectedRole: role),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24), // Pill shape matching image
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: Center(
                        child: Text(
                          'Continue as $title',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          ),
        ],
      ),
    );
  }

  Widget _buildFooterBadge(IconData icon, String text, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 14),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF334155),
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
      size.width * 0.25, 0, 
      size.width * 0.5, size.height * 0.3
    );
    path.quadraticBezierTo(
      size.width * 0.75, size.height * 0.6, 
      size.width, size.height * 0.1
    );
    
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
