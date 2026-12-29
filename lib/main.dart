import 'package:flutter/material.dart';

import 'landing_page.dart';
import 'theme.dart';

void main() {
  runApp(const AtlasApp());
}

class AtlasApp extends StatelessWidget {
  const AtlasApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.ink,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.ink,
      onPrimary: AppColors.paper,
      secondary: AppColors.accent,
      surface: AppColors.paper,
      onSurface: AppColors.ink,
    );

    return MaterialApp(
      title: 'Atlas AI — Watch the water. Read the leaf.',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: AppColors.paper,
        fontFamily: AppFonts.inter,
        tooltipTheme: TooltipThemeData(
          waitDuration: const Duration(milliseconds: 350),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: interStyle(
            size: 12.5,
            color: AppColors.paper,
            weight: FontWeight.w500,
            height: 1.35,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.ink,
          selectionColor: AppColors.mint.withValues(alpha: 0.55),
          selectionHandleColor: AppColors.leaf,
        ),
      ),
      home: const LandingPage(),
    );
  }
}
