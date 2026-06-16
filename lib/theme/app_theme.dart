import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GlowCartColors {
  // Light Mode
  static const Color blushPink = Color(0xFFFFB6C1);
  static const Color lavender = Color(0xFFC8A2C8);
  static const Color peach = Color(0xFFFFD1DC);
  static const Color softCream = Color(0xFFFFF5F8);
  static const Color deepRose = Color(0xFFE91E63);
  static const Color hotPink = Color(0xFFFF69B4);
  static const Color softPink = Color(0xFFFFC1CC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkText = Color(0xFF2D2D2D);
  static const Color greyText = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color gold = Color(0xFFFFD700);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);

  // Dark Mode
  static const Color darkBg = Color(0xFF1A0A14);
  static const Color darkSurface = Color(0xFF2D1526);
  static const Color darkCard = Color(0xFF3D1F34);
  static const Color darkPrimary = Color(0xFFFF69B4);
  static const Color darkAccent = Color(0xFFFFB6C1);
  static const Color darkPlum = Color(0xFF2A1025);

  static LinearGradient pinkGradient = const LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient softGradient = const LinearGradient(
    colors: [Color(0xFFFFB6C1), Color(0xFFC8A2C8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient peachGradient = const LinearGradient(
    colors: [Color(0xFFFFD1DC), Color(0xFFFFB6C1)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient splashGradient = const LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFFFF1493), Color(0xFFC8A2C8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient darkGradient = const LinearGradient(
    colors: [Color(0xFF2D1526), Color(0xFF1A0A14)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class GlowCartTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: GlowCartColors.blushPink,
    scaffoldBackgroundColor: GlowCartColors.softCream,
    colorScheme: ColorScheme.light(
      primary: GlowCartColors.blushPink,
      secondary: GlowCartColors.lavender,
      tertiary: GlowCartColors.peach,
      surface: GlowCartColors.white,
      onPrimary: GlowCartColors.white,
      onSecondary: GlowCartColors.white,
      onSurface: GlowCartColors.darkText,
      error: GlowCartColors.error,
    ),
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: GlowCartColors.darkText,
      displayColor: GlowCartColors.darkText,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: GlowCartColors.softCream,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        color: GlowCartColors.darkText,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: GlowCartColors.darkText),
    ),
    cardTheme: CardThemeData(
      color: GlowCartColors.white,
      elevation: 4,
      shadowColor: GlowCartColors.blushPink.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: GlowCartColors.blushPink,
        foregroundColor: GlowCartColors.white,
        elevation: 4,
        shadowColor: GlowCartColors.blushPink.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: GlowCartColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: GlowCartColors.blushPink.withValues(alpha: 0.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: GlowCartColors.blushPink.withValues(alpha: 0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: GlowCartColors.blushPink, width: 2),
      ),
      hintStyle: GoogleFonts.poppins(color: GlowCartColors.greyText),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: GlowCartColors.white,
      selectedItemColor: GlowCartColors.deepRose,
      unselectedItemColor: GlowCartColors.greyText,
      type: BottomNavigationBarType.fixed,
      elevation: 20,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: GlowCartColors.blushPink,
      foregroundColor: GlowCartColors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: GlowCartColors.darkPrimary,
    scaffoldBackgroundColor: GlowCartColors.darkBg,
    colorScheme: ColorScheme.dark(
      primary: GlowCartColors.darkPrimary,
      secondary: GlowCartColors.lavender,
      tertiary: GlowCartColors.darkAccent,
      surface: GlowCartColors.darkSurface,
      onPrimary: GlowCartColors.white,
      onSecondary: GlowCartColors.white,
      onSurface: GlowCartColors.white,
      error: GlowCartColors.error,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
      bodyColor: GlowCartColors.white,
      displayColor: GlowCartColors.white,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: GlowCartColors.darkBg,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        color: GlowCartColors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: GlowCartColors.white),
    ),
    cardTheme: CardThemeData(
      color: GlowCartColors.darkCard,
      elevation: 4,
      shadowColor: GlowCartColors.darkPrimary.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: GlowCartColors.darkPrimary,
        foregroundColor: GlowCartColors.white,
        elevation: 4,
        shadowColor: GlowCartColors.darkPrimary.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: GlowCartColors.darkSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: GlowCartColors.darkPrimary.withValues(alpha: 0.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: GlowCartColors.darkPrimary.withValues(alpha: 0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: GlowCartColors.darkPrimary, width: 2),
      ),
      hintStyle: GoogleFonts.poppins(color: GlowCartColors.greyText),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: GlowCartColors.darkSurface,
      selectedItemColor: GlowCartColors.darkPrimary,
      unselectedItemColor: GlowCartColors.greyText,
      type: BottomNavigationBarType.fixed,
      elevation: 20,
    ),
  );
}
