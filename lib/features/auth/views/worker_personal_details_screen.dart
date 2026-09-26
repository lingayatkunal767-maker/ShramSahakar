import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'worker_otp_verification_screen.dart';
import '../../../l10n/language_provider.dart';

class WorkerPersonalDetailsScreen extends StatefulWidget {
  const WorkerPersonalDetailsScreen({super.key});

  @override
  State<WorkerPersonalDetailsScreen> createState() => _WorkerPersonalDetailsScreenState();
}

class _WorkerPersonalDetailsScreenState extends State<WorkerPersonalDetailsScreen> {
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color purpleColor = Color(0xFF6B21A8);
    const Color bgColor = Color(0xFFFAFAFC);
    const Color greenColor = Color(0xFF047857);
    
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        final strings = languageProvider.authStrings;
        return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
              onPressed: () => Navigator.pop(context),
            ),
          ),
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
              'SERVICE',
              style: GoogleFonts.inter(
                color: const Color(0xFF111827),
                fontWeight: FontWeight.w800,
                fontSize: 16,
                letterSpacing: 1,
              ),
            ),
            Text(
              'PRO',
              style: GoogleFonts.inter(
                color: purpleColor,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'PRO',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: purpleColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    strings.verificationFlow,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: purpleColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    strings.step2Of3,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: greenColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: purpleColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              Text(
                strings.yourPersonalDetails,
                style: GoogleFonts.ptSerif(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                strings.confirmDetailsToCreate,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: const Color(0xFF4B5563),
                  height: 1.5,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Registry Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFF3F4F6)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6EE7B7).withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.verified, color: greenColor, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  strings.membershipVerified,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: greenColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            strings.sataraLabourSociety,
                            style: GoogleFonts.ptSerif(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            strings.affiliatedUnit412,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Icon(Icons.shield_outlined, color: Color(0xFF4B5563), size: 14),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  strings.officialRegistry,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF4B5563),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Icon(Icons.badge_outlined, color: greenColor, size: 14),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'SOC-45821',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF111827),
                                    ),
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
              ),
              
              const SizedBox(height: 24),
              
              // Full Name Field
              _buildFieldHeader(strings.fullName, rightIcon: Icons.lock_outline, rightText: 'Verified by Society', isVerified: true),
              _buildVerifiedField(Icons.person_outline, 'Ramesh Patil'),
              
              const SizedBox(height: 20),
              
              // Mobile Number Field
              _buildFieldHeader('Registered Mobile Number', rightIcon: Icons.lock_outline, rightText: 'Registry Link', isVerified: true),
              _buildVerifiedField(Icons.phone_android_outlined, '+91 98765 43210'),
              
              const SizedBox(height: 20),
              
              // City Field
              _buildFieldHeader('City / Chapter', rightText: 'From Registry', isVerified: false),
              _buildEditableField(icon: Icons.location_city_outlined, initialValue: 'Satara', readOnly: true),
              
              const SizedBox(height: 20),
              
              // Address Field
              _buildFieldHeader('Current Residential Address', isVerified: false),
              _buildEditableField(icon: Icons.location_on_outlined, hintText: 'Street, locality, pincode', controller: _addressController),
              
              const SizedBox(height: 20),
              
              // Email Field
              _buildFieldHeader('Email Address', rightText: 'Optional', isVerified: false),
              _buildEditableField(icon: Icons.mail_outline, hintText: strings.enterEmailAddress, controller: _emailController),
              
              const SizedBox(height: 32),
              
              // Continue Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkerOtpVerificationScreen(mobileNumber: '98765 43210'),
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
                      'Continue',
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
              
              const SizedBox(height: 16),
              
              Text(
                'Step 3 will verify your registered mobile number via OTP.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: const Color(0xFF6B7280),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Help Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF6EE7B7),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.help_outline, color: greenColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notice incorrect registry data?',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Contact Satara Co-op Desk',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: const Color(0xFF4B5563),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: const Icon(Icons.phone_outlined, color: purpleColor, size: 18),
                    ),
                  ],
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
      },
    );
  }

  Widget _buildFieldHeader(String title, {IconData? rightIcon, String? rightText, required bool isVerified}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.ptSerif(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
          ),
          if (rightText != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (rightIcon != null) ...[
                  Icon(rightIcon, size: 12, color: isVerified ? const Color(0xFF047857) : const Color(0xFF6B7280)),
                  const SizedBox(width: 4),
                ],
                Text(
                  rightText,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: isVerified ? FontWeight.w600 : FontWeight.w400,
                    color: isVerified ? const Color(0xFF047857) : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildVerifiedField(IconData icon, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6B7280), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 15,
                color: const Color(0xFF111827),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Color(0xFF047857),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildEditableField({
    required IconData icon,
    String? hintText,
    String? initialValue,
    TextEditingController? controller,
    bool readOnly = false,
  }) {
    final effectiveController = controller ?? TextEditingController(text: initialValue);
    
    return TextField(
      controller: effectiveController,
      readOnly: readOnly,
      style: GoogleFonts.inter(fontSize: 15, color: const Color(0xFF111827)),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(color: const Color(0xFF9CA3AF)),
        prefixIcon: Icon(icon, color: const Color(0xFF6B7280), size: 20),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFF3F4F6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFF3F4F6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6B21A8)),
        ),
      ),
    );
  }
}
