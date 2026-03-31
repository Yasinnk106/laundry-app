import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';
import 'package:laundry_app/features/experience/presentation/screens/laundry_experience_screen.dart';

class LaundryApp extends StatelessWidget {
  const LaundryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laundry Care',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const LaundryExperienceScreen(),
    );
  }
}
