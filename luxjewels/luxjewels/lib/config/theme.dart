import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Paleta de colores de LuxJewels 💍
/// Joyería y accesorios de moda — Dorado elegante
class AppTheme {
  static const Color primaryColor = Color(0xFFF9A825); // Dorado principal
  static const Color secondaryColor = Color(0xFFFFD54F); // Dorado claro
  static const Color bgColor = Color(0xFFFFFDF7); // Crema casi blanco
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color accentDark = Color(0xFF6D4C00); // Dorado oscuro / texto sobre crema

  static ThemeData get theme {
    // Base de Material 3 sin tipografía aún
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    );

    // Aplica Roboto a TODO el textTheme: títulos, cuerpo, labels, etc.
    // Cualquier Text() de la app que no defina su propia fuente
    // heredará Roboto automáticamente desde aquí.
    final robotoTextTheme = GoogleFonts.robotoTextTheme(base.textTheme).apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    );

    return base.copyWith(
      scaffoldBackgroundColor: bgColor,
      textTheme: robotoTextTheme,
      primaryTextTheme: GoogleFonts.robotoTextTheme(base.primaryTextTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.roboto(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 2,
        shadowColor: primaryColor.withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: accentDark),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: GoogleFonts.roboto(),
        hintStyle: GoogleFonts.roboto(),
      ),
      chipTheme: ChipThemeData(
        selectedColor: primaryColor,
        backgroundColor: Colors.grey.shade100,
        labelStyle: GoogleFonts.roboto(fontSize: 13),
        secondaryLabelStyle: GoogleFonts.roboto(color: Colors.white),
        shape: StadiumBorder(side: BorderSide(color: Colors.grey.shade200)),
      ),
      dividerTheme:
          DividerThemeData(color: Colors.grey.shade200, thickness: 1),
    );
  }
}

