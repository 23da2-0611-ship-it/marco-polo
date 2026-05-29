import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTypography {
  static TextStyle displayLarge({Color color = AppColors.onSurface}) =>
      GoogleFonts.notoSerif(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.8,
        color: color,
      );

  static TextStyle headlineMedium({Color color = AppColors.onSurface}) =>
      GoogleFonts.notoSerif(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: color,
      );

  static TextStyle titleSmall({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: color,
      );

  static TextStyle bodyMedium({Color color = AppColors.onSurfaceVariant}) =>
      GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: color,
      );

  static TextStyle labelCaps({Color color = AppColors.tertiary}) =>
      GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        height: 1.0,
        color: color,
      );

  static TextStyle labelTiny({Color color = AppColors.tertiary}) =>
      GoogleFonts.manrope(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.0,
        height: 1.0,
        color: color,
      );
}
