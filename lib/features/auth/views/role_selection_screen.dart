import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'signup_screen.dart';
import 'worker_membership_verification_screen.dart';
import 'signup_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color purpleColor = Color(0xFF5B42DF);
    const Color greenColor = Color(0xFF15803D);
    const Color bgPurple = Color(0xFFFAFAFC);
    
    return Scaffold(
      backgroundColor: bgPurple,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header section
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome! 👋',
                          style: GoogleFonts.inter(
                            color: purpleColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Choose Your Role',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF0F172A),
                            fontWeight: FontWeight.w800,
                            fontSize: 26,
                            letterSpacing: -1.0,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Select how you want to continue with\nCoopServe and get started.',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF64748B),
                            fontSize: 13,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                    // Optional decorative dots could be added here
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Customer Card
              _buildRoleCard(
                context,
                title: 'Customer',
                description: 'Book trusted home services\nquickly and easily.',
                imagePath: 'assets/images/customer_avatar.jpg',
                iconBg: const Color(0xFFEEECFC),
                iconColor: purpleColor,
                titleIcon: Icons.person_outline_rounded,
                primaryColor: purpleColor,
                role: 'customer',
                features: [
                  _FeatureItem(Icons.verified_user_outlined, 'Verified & trusted professionals'),
                  _FeatureItem(Icons.calendar_today_outlined, 'Easy booking in a few steps'),
                  _FeatureItem(Icons.credit_card_outlined, 'Secure payments'),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Worker Card
              _buildRoleCard(
                context,
                title: 'Worker',
                description: 'Offer your skills, find jobs\nand grow your business.',
                imagePath: 'assets/images/worker_avatar.jpg',
                iconBg: const Color(0xFFE8F6ED),
                iconColor: greenColor,
                titleIcon: Icons.work_outline_rounded,
                primaryColor: greenColor,
                role: 'worker',
                features: [
                  _FeatureItem(Icons.location_on_outlined, 'Get jobs near you'),
                  _FeatureItem(Icons.trending_up_rounded, 'Grow your business'),
                  _FeatureItem(Icons.access_time_rounded, 'Work on your own terms'),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Bottom Badges Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F1FA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: _buildBadge(Icons.verified_rounded, 'Trusted Platform', 'Verified professionals\nyou can rely on', purpleColor)),
                      Expanded(child: _buildBadge(Icons.lock_rounded, 'Secure & Safe', 'Your data and payments\nare always protected', purpleColor)),
                      Expanded(child: _buildBadge(Icons.people_alt_rounded, 'Loved by Users', 'Thousands of happy\ncustomers & workers', purpleColor)),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shield_outlined, color: purpleColor, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    'Your safety is our top priority.',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(BuildContext context, {
    required String title,
    required String description,
    required String imagePath,
    required Color iconBg,
    required Color iconColor,
    required IconData titleIcon,
    required Color primaryColor,
    required String role,
    required List<_FeatureItem> features,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Image
                  Container(
                    width: 75,
                    height: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: iconBg,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(imagePath, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: iconBg,
                        child: Icon(Icons.person, size: 40, color: iconColor),
                      );
                    }),
                  ),
                  const SizedBox(width: 12),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon + Title
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: iconBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(titleIcon, color: iconColor, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                title,
                                style: GoogleFonts.inter(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF0F172A),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          description,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: const Color(0xFF64748B),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Features
                        ...features.map((f) => Padding(
                          padding: const EdgeInsets.only(bottom: 6.0),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: iconBg,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(f.icon, size: 10, color: iconColor),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  f.text,
                                  style: GoogleFonts.inter(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF334155),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 42,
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
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Continue as $title',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(IconData icon, String title, String subtitle, Color primaryColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: primaryColor, size: 14),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 8,
                  color: const Color(0xFF64748B),
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final String text;

  _FeatureItem(this.icon, this.text);
}
