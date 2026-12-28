import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Warna dari desain referensi.
class AppColors {
  static const bg = Color(0xFFF6F8F7);
  static const ink = Color(0xFF14302B);
  static const primary = Color(0xFF0F6E5F);
  static const primaryDark = Color(0xFF0A5246);
  static const mint = Color(0xFFDDF1EC);
  static const muted = Color(0xFF4F635E);
  static const border = Color(0xFFB9C8C4);
  static const divider = Color(0xFFE1E8E6);
  static const salmon = Color(0xFFFBE8E2);
  static const salmonText = Color(0xFF943A22);
  static const amber = Color(0xFFFFF1D1);
  static const amberText = Color(0xFF704900);
  static const neutralChip = Color(0xFFEAEFED);
  static const neutralChipText = Color(0xFF3F524D);

  // Zona grafik KMS
  static const zoneYellow = Color(0xFFFFE58A);
  static const zoneGreen = Color(0xFFA8DDB5);
  static const zoneRed = Color(0xFFF6B8AE);
  static const bgmLine = Color(0xFFB3261E);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.bg,
  );
  return base.copyWith(
    textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme)
        .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
  );
}
