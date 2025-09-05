import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the Bone Fracture Detector application.
class AppTheme {
  AppTheme._();

  // Primary colors
  static const Color primary900 =
      Color(0xFF312E81); // App header, primary buttons in hover state
  static const Color primary800 =
      Color(0xFF3730A3); // Secondary navigation, selected state indicators
  static const Color primary700 =
      Color(0xFF4338CA); // Primary action buttons, key interactive elements
  static const Color primary600 =
      Color(0xFF4F46E5); // Primary interactive elements, focus states
  static const Color primary500 =
      Color(0xFF6366F1); // Accent elements, progress indicators
  static const Color primary400 =
      Color(0xFF818CF8); // Secondary accents, selection highlights
  static const Color primary300 =
      Color(0xFFA5B4FC); // Subtle highlights, disabled button states
  static const Color primary200 = Color(
      0xFFC7D2FE); // Background accents, hover states for secondary elements
  static const Color primary100 =
      Color(0xFFE0E7FF); // Subtle backgrounds, selected item highlights
  static const Color primary50 =
      Color(0xFFEEF2FF); // Very subtle backgrounds, section dividers

  // Neutral colors
  static const Color neutral900 =
      Color(0xFF0F172A); // Primary text, high emphasis content
  static const Color neutral800 = Color(0xFF1E293B); // Secondary text, headers
  static const Color neutral700 = Color(0xFF334155); // Tertiary text, labels
  static const Color neutral600 =
      Color(0xFF475569); // Placeholder text, disabled text
  static const Color neutral500 = Color(0xFF64748B); // Borders, dividers
  static const Color neutral400 =
      Color(0xFF94A3B8); // Disabled controls, secondary borders
  static const Color neutral300 =
      Color(0xFFCBD5E1); // Subtle borders, tertiary elements
  static const Color neutral200 =
      Color(0xFFE2E8F0); // Input backgrounds, secondary surfaces
  static const Color neutral100 =
      Color(0xFFF1F5F9); // Page backgrounds, card backgrounds
  static const Color neutral50 =
      Color(0xFFF8FAFC); // Primary background, modal backgrounds

  // Semantic colors
  static const Color success600 =
      Color(0xFF059669); // Success states, confirmations, healthy indicators
  static const Color success100 =
      Color(0xFFD1FAE5); // Success backgrounds, confirmation backgrounds
  static const Color warning500 =
      Color(0xFFF59E0B); // Warning states, alerts, caution indicators
  static const Color warning100 =
      Color(0xFFFEF3C7); // Warning backgrounds, alert backgrounds
  static const Color error600 =
      Color(0xFFE11D48); // Error states, critical alerts, fracture indicators
  static const Color error100 =
      Color(0xFFFFE4E6); // Error backgrounds, fracture highlight backgrounds
  static const Color info600 =
      Color(0xFF0284C7); // Information states, help indicators
  static const Color info100 =
      Color(0xFFE0F2FE); // Information backgrounds, help backgrounds

  // Light theme colors
  static const Color backgroundLight = neutral50;
  static const Color surfaceLight = neutral50;
  static const Color cardLight = neutral100;
  static const Color dialogLight = neutral50;
  static const Color dividerLight = neutral300;
  static const Color shadowLight = Color(0x1F000000);

  // Dark theme colors
  static const Color backgroundDark = neutral900;
  static const Color surfaceDark = neutral800;
  static const Color cardDark = neutral800;
  static const Color dialogDark = neutral800;
  static const Color dividerDark = neutral700;
  static const Color shadowDark = Color(0x1FFFFFFF);

  // Text colors
  static const Color textHighEmphasisLight = neutral900;
  static const Color textMediumEmphasisLight = neutral700;
  static const Color textDisabledLight = neutral500;

  static const Color textHighEmphasisDark = neutral50;
  static const Color textMediumEmphasisDark = neutral300;
  static const Color textDisabledDark = neutral500;

  /// Light theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: primary600,
      onPrimary: neutral50,
      primaryContainer: primary100,
      onPrimaryContainer: primary900,
      secondary: info600,
      onSecondary: neutral50,
      secondaryContainer: info100,
      onSecondaryContainer: info600,
      tertiary: success600,
      onTertiary: neutral50,
      tertiaryContainer: success100,
      onTertiaryContainer: success600,
      error: error600,
      onError: neutral50,
      errorContainer: error100,
      onErrorContainer: error600,
      surface: surfaceLight,
      onSurface: textHighEmphasisLight,
      surfaceContainerHighest: cardLight,
      onSurfaceVariant: textMediumEmphasisLight,
      outline: dividerLight,
      outlineVariant: neutral300,
      shadow: shadowLight,
      scrim: shadowLight,
      inverseSurface: surfaceDark,
      onInverseSurface: textHighEmphasisDark,
      inversePrimary: primary300,
    ),
    scaffoldBackgroundColor: backgroundLight,
    cardColor: cardLight,
    dividerColor: dividerLight,
    appBarTheme: const AppBarTheme(
      color: primary700,
      foregroundColor: neutral50,
      elevation: 2.0,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
      color: cardLight,
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      clipBehavior: Clip.antiAlias,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surfaceLight,
      selectedItemColor: primary700,
      unselectedItemColor: textMediumEmphasisLight,
      type: BottomNavigationBarType.fixed,
      elevation: 8.0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primary600,
      foregroundColor: neutral50,
      elevation: 4.0,
      highlightElevation: 8.0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: neutral50,
        backgroundColor: primary700,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        elevation: 2.0,
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary700,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: primary600, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary700,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    textTheme: _buildTextTheme(isLight: true),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: neutral200,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primary600, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: error600, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: error600, width: 2.0),
      ),
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasisLight,
      ),
      hintStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textDisabledLight,
      ),
      prefixIconColor: neutral600,
      suffixIconColor: neutral600,
      errorStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: error600,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary600;
        }
        return neutral300;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary200;
        }
        return neutral200;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary600;
        }
        return null;
      }),
      checkColor: WidgetStateProperty.all(neutral50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary600;
        }
        return neutral600;
      }),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary600,
      circularTrackColor: primary100,
      linearTrackColor: primary100,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primary600,
      thumbColor: primary600,
      overlayColor: primary200,
      inactiveTrackColor: neutral300,
      valueIndicatorColor: primary700,
      valueIndicatorTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: neutral50,
      ),
    ),
    tabBarTheme: const TabBarTheme(
      labelColor: primary700,
      unselectedLabelColor: neutral600,
      indicatorColor: primary600,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: neutral800.withAlpha(230),
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: neutral50,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: neutral800,
      contentTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: neutral50,
      ),
      actionTextColor: primary300,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: neutral200,
      disabledColor: neutral200.withAlpha(153),
      selectedColor: primary100,
      secondarySelectedColor: info100,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasisLight,
      ),
      secondaryLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: info600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: dialogLight,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: dialogLight,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
    ),
  );

  /// Dark theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: primary400,
      onPrimary: primary900,
      primaryContainer: primary800,
      onPrimaryContainer: primary100,
secondary: info400,
      onSecondary: info900,
secondaryContainer: info700,
      onSecondaryContainer: info100,
      tertiary: success400,
      onTertiary: success900,
      tertiaryContainer: success700,
      onTertiaryContainer: success100,
      error: error400,
      onError: error900,
      errorContainer: error700,
      onErrorContainer: error100,
      surface: surfaceDark,
      onSurface: textHighEmphasisDark,
      surfaceContainerHighest: cardDark,
      onSurfaceVariant: textMediumEmphasisDark,
      outline: dividerDark,
      outlineVariant: neutral700,
      shadow: shadowDark,
      scrim: shadowDark,
      inverseSurface: surfaceLight,
      onInverseSurface: textHighEmphasisLight,
      inversePrimary: primary700,
    ),
    scaffoldBackgroundColor: backgroundDark,
    cardColor: cardDark,
    dividerColor: dividerDark,
    appBarTheme: const AppBarTheme(
      color: neutral800,
      foregroundColor: neutral50,
      elevation: 2.0,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
      color: cardDark,
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      clipBehavior: Clip.antiAlias,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surfaceDark,
      selectedItemColor: primary400,
      unselectedItemColor: textMediumEmphasisDark,
      type: BottomNavigationBarType.fixed,
      elevation: 8.0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primary400,
      foregroundColor: primary900,
      elevation: 4.0,
      highlightElevation: 8.0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: primary900,
        backgroundColor: primary400,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        elevation: 2.0,
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary400,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: primary400, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary400,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    ),
    textTheme: _buildTextTheme(isLight: false),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: neutral700,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primary400, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: error400, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: error400, width: 2.0),
      ),
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasisDark,
      ),
      hintStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textDisabledDark,
      ),
      prefixIconColor: neutral400,
      suffixIconColor: neutral400,
      errorStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: error400,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary400;
        }
        return neutral600;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary700;
        }
        return neutral700;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary400;
        }
        return null;
      }),
      checkColor: WidgetStateProperty.all(primary900),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary400;
        }
        return neutral400;
      }),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary400,
      circularTrackColor: primary800,
      linearTrackColor: primary800,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primary400,
      thumbColor: primary400,
      overlayColor: primary700,
      inactiveTrackColor: neutral600,
      valueIndicatorColor: primary400,
      valueIndicatorTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: primary900,
      ),
    ),
    tabBarTheme: const TabBarTheme(
      labelColor: primary400,
      unselectedLabelColor: neutral400,
      indicatorColor: primary400,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: neutral200.withAlpha(230),
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: neutral800,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: neutral200,
      contentTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: neutral800,
      ),
      actionTextColor: primary700,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: neutral700,
      disabledColor: neutral700.withAlpha(153),
      selectedColor: primary800,
selectedColor: primary800,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasisDark,
      ),
      secondaryLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
color: info400,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: dialogDark,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: dialogDark,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
    ),
  );

  /// Helper method to build text theme based on brightness
  static TextTheme _buildTextTheme({required bool isLight}) {
    final Color textHighEmphasis =
        isLight ? textHighEmphasisLight : textHighEmphasisDark;
    final Color textMediumEmphasis =
        isLight ? textMediumEmphasisLight : textMediumEmphasisDark;
    final Color textDisabled = isLight ? textDisabledLight : textDisabledDark;

    return TextTheme(
      // Display styles
      displayLarge: GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: textHighEmphasis,
        letterSpacing: -0.5,
        height: 1.2,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: textHighEmphasis,
        letterSpacing: -0.25,
        height: 1.2,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.3,
      ),

      // Headline styles
      headlineLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.4,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.15,
        height: 1.4,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.5,
      ),

      // Body styles
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.5,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.25,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.4,
        height: 1.5,
      ),

      // Label styles
      labelLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.5,
        height: 1.5,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasis,
        letterSpacing: 0.5,
        height: 1.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasis,
        letterSpacing: 0.5,
        height: 1.5,
      ),

      // Title styles
      titleLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.4,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0.15,
        height: 1.5,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.5,
      ),
    );
  }

  /// Theme mode helper
  static ThemeMode getThemeMode(String mode) {
    switch (mode) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.system;
    }
  }

// Additional colors for dark theme
  static const Color info200 = Color(0xFFBAE6FD);
  static const Color info400 = Color(0xFF38BDF8);
  static const Color info400 = Color(0xFF38BDF8);
  static const Color info700 = Color(0xFF0369A1);
  static const Color info900 = Color(0xFF0C4A6E);
  static const Color success400 = Color(0xFF34D399);
  static const Color success700 = Color(0xFF047857);
  static const Color success900 = Color(0xFF064E3B);
  static const Color error400 = Color(0xFFFB7185);
  static const Color error700 = Color(0xBE123C);
  static const Color error900 = Color(0xFF881337);
}
