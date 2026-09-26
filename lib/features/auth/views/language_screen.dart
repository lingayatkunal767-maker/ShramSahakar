import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/language_provider.dart';
import 'role_selection_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';
  String? selectedOtherLanguage;

  final List<String> mainLanguages = [
    'English',
    'हिन्दी',
    'मराठी',
  ];

  final List<String> otherLanguagesList = [
    'Malayalam',
    'Punjabi',
    'Bengali',
    'Tamil',
    'Telugu',
    'Gujarati',
    'Kannada',
    'Odia'
  ];

  void _setLanguage(String lang) {
    setState(() {
      selectedLanguage = lang;
    });
    String code = 'en';
    if (lang == 'हिन्दी') code = 'hi';
    if (lang == 'मराठी') code = 'mr';
    languageProvider.setLanguage(code);
  }

  void _showOtherLanguagesBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Language',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: otherLanguagesList.length,
                    itemBuilder: (context, index) {
                      final lang = otherLanguagesList[index];
                      return ListTile(
                        title: Text(
                          lang,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onTap: () {
                          _setLanguage(lang);
                          setState(() {
                            selectedOtherLanguage = lang;
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine the label for the 4th option
    final otherOptionLabel = selectedOtherLanguage ?? 'Other languages';
    final options = [...mainLanguages, otherOptionLabel];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: languageProvider,
          builder: (context, _) {
            final strings = languageProvider.authStrings;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                const SizedBox(height: 24),
                // Logo placeholder and Subtitle
                Center(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/shramsahakar_logo_new.png',
                        height: 100,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Text(
                            'Logo missing',
                            style: TextStyle(color: Colors.red),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Title
                Text(
                  strings.chooseYourLanguage,
                  style: GoogleFonts.inter(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF111827),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                // Subtitle
                Text(
                  strings.selectPreferredLanguage,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: const Color(0xFF4B5563),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 24),
                
                // Language List - Using Column instead of ListView so it sizes to content
                // and avoids scrolling if there is space.
                ...List.generate(options.length, (index) {
                  final language = options[index];
                  final isSelected = selectedLanguage == language;
                  final isOtherOption = index == options.length - 1;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: GestureDetector(
                      onTap: () {
                        if (isOtherOption) {
                          _showOtherLanguagesBottomSheet();
                        } else {
                          _setLanguage(language);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFF9F5FF)
                              : Colors.white,
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF461B83)
                                : const Color(0xFFE5E7EB),
                            width: isSelected ? 2 : 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              language,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: isSelected 
                                    ? const Color(0xFF111827)
                                    : const Color(0xFF374151),
                              ),
                            ),
                            if (isOtherOption && !isSelected)
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Color(0xFF6B7280),
                              )
                            else
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF461B83)
                                        : const Color(0xFFD1D5DB),
                                    width: isSelected ? 6 : 1.5,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                
                const SizedBox(height: 8),
                // Info Text
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Your language can be changed later from Settings.',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: const Color(0xFF6B7280),
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Continue Button
                ElevatedButton(
                  onPressed: () {
                    // Map display name to lang code and update the global provider
                    final langCode = selectedLanguage == 'हिन्दी'
                        ? 'hi'
                        : selectedLanguage == 'मराठी'
                            ? 'mr'
                            : 'en';
                    languageProvider.setLanguage(langCode);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RoleSelectionScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF461B83),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        strings.continueText,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 20,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Footer text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 14,
                      color: Color(0xFF059669),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Secure • Inclusive • Cooperative',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF059669),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    ),
  ),
);
  }
}
