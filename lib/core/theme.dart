import 'package:flutter/material.dart';

class AppTheme {
  // global notifier so any widget can listen and switch light/dark mode
  static final ValueNotifier<ThemeMode> themeNotifier =
  ValueNotifier(ThemeMode.light);

  // COLORS
  // main brand color used for buttons highlights etc.
  static const Color primary = Color(0xFFC8A97E);
  static const Color primaryLight = Color(0xFFE6D2BE);
  static const Color primaryDark = Color(0xFF8B6F4E);

  // app background color
  static const Color background = Color(0xFFF5E9DD);

  static const Color softWhite = Color(0xFFEEEAE4);
  static const Color offWhite = Color(0xFFFAF7F4);

  static const Color creamDark = Color(0xFFE8E0D8);

  static const Color darkBeige = Color(0xFFD4B896);
  static const Color peachBeige = Color(0xFFF2E4D8);

  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static const Color lightGrey = Color(0xFF9E9E9E);

  // for errors / warnings
  static const Color danger = Color(0xFFE53935);
  static const Color success = Color(0xFF4CAF50);

  // SPACING
  // keeping spacing values consistent everywhere instead of random numbers
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space14 = 14;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;

  //  TEXT STYLES
  // big bold title used for main page headers
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );
  // medium title used for section headers
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: primary,
  );
  // normal text grey color for less important info
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 14,
    color: lightGrey,
  );

  // CARD DECORATION
  // reusable decoration for cards (rounded corners + light shadow)
  static BoxDecoration cardDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  // BUTTON STYLE
  // default style for all elevated buttons in the app
  static final ButtonStyle primaryButton = ElevatedButton.styleFrom(
    backgroundColor: primary,
    foregroundColor: white,
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );

  // INPUT DECORATION
  // standard look for text fields with optional leading icon
  static InputDecoration inputDecoration(
      String label, {
        IconData? icon,
      }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, color: primary) : null,
      filled: true,
      fillColor: white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primary),
      ),
    );
  }

  //  HORIZONTAL PADDING
  // responsive padding based on screen width
  static double horizontalPadding(BuildContext context) {
    return MediaQuery.of(context).size.width * 0.06;
  }

  //  LIGHT THEME

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    cardColor: white,
    dividerColor: creamDark,
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: primaryDark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      iconTheme: IconThemeData(color: black),
      titleTextStyle: TextStyle(
        color: black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: primaryButton,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: primary,
      unselectedItemColor: lightGrey,
      backgroundColor: white,
    ),
  );

  //  DARK THEME

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1E1E1E),
    primaryColor: primary,
    cardColor: const Color(0xFF2A2A2A),
    dividerColor: Colors.white12,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: primaryLight,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      elevation: 0,
      iconTheme: IconThemeData(color: white),
      titleTextStyle: TextStyle(
        color: white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: primaryButton,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: primary,
      unselectedItemColor: lightGrey,
      backgroundColor: Color(0xFF2A2A2A),
    ),
  );
}