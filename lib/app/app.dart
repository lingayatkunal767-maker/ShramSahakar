import 'package:flutter/material.dart';
import '../l10n/language_provider.dart';
import 'routes/app_router.dart';
import 'theme/app_theme.dart';

class CooperativeGigApp extends StatelessWidget {
  const CooperativeGigApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageProvider,
      builder: (context, _) {
        return MaterialApp.router(
          title: 'ShramSahakar',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
