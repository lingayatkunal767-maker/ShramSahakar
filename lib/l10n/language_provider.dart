import 'package:flutter/material.dart';
import 'worker_strings.dart';
import 'customer_strings.dart';
import 'auth_strings.dart';

/// Global singleton LanguageProvider.
/// Use [languageProvider] anywhere — no BuildContext needed.
/// Screens that want to rebuild on language change should use
/// [ListenableBuilder] or [AnimatedBuilder] with [languageProvider].
class LanguageProvider extends ChangeNotifier {
  LanguageProvider._();
  static final LanguageProvider _instance = LanguageProvider._();

  String _lang = 'en'; // 'en' | 'hi' | 'mr'

  String get lang => _lang;

  WorkerStrings get strings => WorkerStrings.of(_lang);

  CustomerStrings get customerStrings => CustomerStrings.of(_lang);
  
  AuthStrings get authStrings => AuthStrings.of(_lang);

  /// Call this when the user picks a language on the Language Selection screen.
  void setLanguage(String lang) {
    if (_lang == lang) return;
    _lang = lang;
    notifyListeners();
  }
}

/// Global accessor — use from anywhere (routes, screens, language screen).
final languageProvider = LanguageProvider._instance;
