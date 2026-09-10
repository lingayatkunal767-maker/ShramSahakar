import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase with placeholder credentials
  // Replace with actual keys when environment is set up
  await Supabase.initialize(
    url: 'https://placeholder-project.supabase.co',
    publishableKey: 'placeholder-anon-key',
  );

  runApp(
    MultiProvider(
      providers: [
        // Add more providers here later
        Provider(create: (_) => 'PlaceholderProvider'),
      ],
      child: const CooperativeGigApp(),
    ),
  );
}
