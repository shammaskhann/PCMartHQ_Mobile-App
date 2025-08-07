import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ==================== //
// === Color Scheme === //
// ==================== //
const Color lightPrimary = Color(0xFF3be4e4);
const Color lightPrimaryVariant = Color(0xFF30b7b7);
// Light Theme Colors
// const Color _lightPrimary = Color(0xFF4A4AE8); // Vibrant electric blue
// const Color _lightPrimaryVariant = Color(0xFF3838B8);
const Color _lightPrimary = Color(0xFF3be4e4);
const Color _lightPrimaryVariant = Color(0xFF30b7b7);
const Color _lightSecondary = Color(0xFF03DAC6); // Teal accent
const Color _lightSecondaryVariant = Color(0xFF018786);
const Color _lightBackground = Color(0xFFFAFAFA); // Very light gray
const Color _lightSurface = Color(0xFFFFFFFF); // Pure white
const Color _lightError = Color(0xFFB00020); // Deep red
const Color _lightOnPrimary = Color(0xFFFFFFFF); // White
const Color _lightOnSecondary = Color(0xFF000000); // Black
const Color _lightOnBackground = Color(0xFF1A1A1A); // Near black
const Color _lightOnSurface = Color(0xFF1A1A1A); // Near black
const Color _lightOnError = Color(0xFFFFFFFF); // White

// Dark Theme Colors
const Color _darkPrimary = Color(0xFF7C7CFF); // Lighter electric blue
const Color _darkPrimaryVariant = Color(0xFF5E5EE0);
const Color _darkSecondary = Color(0xFF03DAC6); // Same teal accent
const Color _darkSecondaryVariant = Color(0xFF00B4A4);
const Color _darkBackground = Color(0xFF121212); // True dark
const Color _darkSurface = Color(0xFF1E1E1E); // Slightly lighter dark
const Color _darkError = Color(0xFFCF6679); // Soft red
const Color _darkOnPrimary = Color(0xFF000000); // Black
const Color _darkOnSecondary = Color(0xFF000000); // Black
const Color _darkOnBackground = Color(0xFFFFFFFF); // White
const Color _darkOnSurface = Color(0xFFFFFFFF); // White
const Color _darkOnError = Color(0xFF000000); // Black

// Semantic Colors (used across both themes)
const Color _successColor = Color(0xFF4CAF50);
const Color _warningColor = Color(0xFFFFC107);
const Color _infoColor = Color(0xFF2196F3);
const Color _disabledColor = Color(0xFF9E9E9E);

// ==================== //
// === Typography === //
// ==================== //

class AppTextTheme {
  // Display Styles (Dreadnought - for headings)
  static TextStyle displayLarge = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 57.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static TextStyle displayMedium = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 45.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
    height: 1.16,
  );

  static TextStyle displaySmall = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 36.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
    height: 1.22,
  );

  // Headline Styles (Dreadnought - for section headings)
  static TextStyle headlineLarge = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 32.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
    height: 1.25,
  );

  static TextStyle headlineMedium = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 28.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
    height: 1.29,
  );

  static TextStyle headlineSmall = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 24.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.0,
    height: 1.33,
  );

  // Title Styles (Xirod - for card titles, dialogs)
  static TextStyle titleLarge = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 22.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.0,
    height: 1.27,
  );

  static TextStyle titleMedium = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 18.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.33,
  );

  static TextStyle titleSmall = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  // Body Styles (Xirod - for regular text)
  static TextStyle bodyLarge = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  );

  static TextStyle bodyMedium = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static TextStyle bodySmall = TextStyle(
    fontFamily: 'Dreadnought',
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
  );

  // Label Styles (Xirod - for buttons, captions)
  static TextStyle labelLarge = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle labelMedium = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
  );

  static TextStyle labelSmall = TextStyle(
    fontFamily: 'Xirod',
    fontSize: 11.0.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.45,
  );
}

// ==================== //
// === Theme Data === //
// ==================== //

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: _lightPrimary,
      primaryColorLight: _lightPrimaryVariant,
      primaryColorDark: _lightPrimaryVariant,
      secondaryHeaderColor: _lightSecondary,
      scaffoldBackgroundColor: _lightBackground,
      cardColor: _lightSurface,
      // errorColor: _lightError,
      disabledColor: _disabledColor,
      colorScheme: const ColorScheme.light(
        primary: _lightPrimary,
        // primaryVariant: _lightPrimaryVariant,
        secondary: _lightSecondary,
        // secondaryVariant: _lightSecondaryVariant,
        surface: _lightSurface,
        surfaceBright: _lightBackground,
        error: _lightError,
        onPrimary: _lightOnPrimary,
        onSecondary: _lightOnSecondary,
        onSurface: _lightOnSurface,
        onSurfaceVariant: _lightOnBackground,
        onError: _lightOnError,
      ),
      textTheme: TextTheme(
        displayLarge:
            AppTextTheme.displayLarge.copyWith(color: _lightOnBackground),
        displayMedium:
            AppTextTheme.displayMedium.copyWith(color: _lightOnBackground),
        displaySmall:
            AppTextTheme.displaySmall.copyWith(color: _lightOnBackground),
        headlineLarge:
            AppTextTheme.headlineLarge.copyWith(color: _lightOnBackground),
        headlineMedium:
            AppTextTheme.headlineMedium.copyWith(color: _lightOnBackground),
        headlineSmall:
            AppTextTheme.headlineSmall.copyWith(color: _lightOnBackground),
        titleLarge: AppTextTheme.titleLarge.copyWith(color: _lightOnBackground),
        titleMedium:
            AppTextTheme.titleMedium.copyWith(color: _lightOnBackground),
        titleSmall: AppTextTheme.titleSmall.copyWith(color: _lightOnBackground),
        bodyLarge: AppTextTheme.bodyLarge.copyWith(color: _lightOnBackground),
        bodyMedium: AppTextTheme.bodyMedium.copyWith(color: _lightOnBackground),
        bodySmall: AppTextTheme.bodySmall.copyWith(color: _lightOnBackground),
        labelLarge: AppTextTheme.labelLarge.copyWith(color: _lightOnBackground),
        labelMedium:
            AppTextTheme.labelMedium.copyWith(color: _lightOnBackground),
        labelSmall: AppTextTheme.labelSmall.copyWith(color: _lightOnBackground),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _lightSurface,
        titleTextStyle:
            AppTextTheme.titleLarge.copyWith(color: _lightOnSurface),
        iconTheme: const IconThemeData(color: _lightOnSurface),
      ),
      buttonTheme: ButtonThemeData(
        buttonColor: _lightPrimary,
        disabledColor: _disabledColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: _lightPrimary,
          backgroundColor: _lightOnPrimary,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _lightPrimary,
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _lightPrimary,
          side: BorderSide(color: _lightPrimary),
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightSurface,
        contentPadding:
            EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 16.0.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _lightOnSurface.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _lightPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _lightError),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _lightError, width: 1.5),
        ),
        labelStyle: AppTextTheme.bodyMedium
            .copyWith(color: _lightOnSurface.withOpacity(0.6)),
        hintStyle: AppTextTheme.bodyMedium
            .copyWith(color: _lightOnSurface.withOpacity(0.4)),
      ),
      cardTheme: CardTheme(
        elevation: 0,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        margin: EdgeInsets.zero,
        color: _lightSurface,
      ),
      dividerTheme: DividerThemeData(
        color: _lightOnSurface.withOpacity(0.12),
        thickness: 1.0,
        space: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _lightSurface,
        disabledColor: _disabledColor,
        selectedColor: _lightPrimary,
        secondarySelectedColor: _lightSecondary,
        padding: EdgeInsets.symmetric(horizontal: 12.0.w),
        labelStyle: AppTextTheme.labelMedium,
        secondaryLabelStyle:
            AppTextTheme.labelMedium.copyWith(color: _lightOnPrimary),
        brightness: Brightness.light,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        backgroundColor: _lightOnBackground,
        contentTextStyle:
            AppTextTheme.bodyMedium.copyWith(color: _lightBackground),
        actionTextColor: _lightPrimary,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: _darkPrimary,
      primaryColorLight: _darkPrimaryVariant,
      primaryColorDark: _darkPrimaryVariant,
      secondaryHeaderColor: _darkSecondary,
      scaffoldBackgroundColor: _darkBackground,
      cardColor: _darkSurface,
      // errorColor: _darkError,
      disabledColor: _disabledColor,
      colorScheme: const ColorScheme.dark(
        primary: _darkPrimary,
        // primaryVariant: _darkPrimaryVariant,
        secondary: _darkSecondary,
        // secondaryVariant: _darkSecondaryVariant,
        surface: _darkSurface,
        background: _darkBackground,
        error: _darkError,
        onPrimary: _darkOnPrimary,
        onSecondary: _darkOnSecondary,
        onSurface: _darkOnSurface,
        onBackground: _darkOnBackground,
        onError: _darkOnError,
      ),
      textTheme: TextTheme(
        displayLarge:
            AppTextTheme.displayLarge.copyWith(color: _darkOnBackground),
        displayMedium:
            AppTextTheme.displayMedium.copyWith(color: _darkOnBackground),
        displaySmall:
            AppTextTheme.displaySmall.copyWith(color: _darkOnBackground),
        headlineLarge:
            AppTextTheme.headlineLarge.copyWith(color: _darkOnBackground),
        headlineMedium:
            AppTextTheme.headlineMedium.copyWith(color: _darkOnBackground),
        headlineSmall:
            AppTextTheme.headlineSmall.copyWith(color: _darkOnBackground),
        titleLarge: AppTextTheme.titleLarge.copyWith(color: _darkOnBackground),
        titleMedium:
            AppTextTheme.titleMedium.copyWith(color: _darkOnBackground),
        titleSmall: AppTextTheme.titleSmall.copyWith(color: _darkOnBackground),
        bodyLarge: AppTextTheme.bodyLarge.copyWith(color: _darkOnBackground),
        bodyMedium: AppTextTheme.bodyMedium.copyWith(color: _darkOnBackground),
        bodySmall: AppTextTheme.bodySmall.copyWith(color: _darkOnBackground),
        labelLarge: AppTextTheme.labelLarge.copyWith(color: _darkOnBackground),
        labelMedium:
            AppTextTheme.labelMedium.copyWith(color: _darkOnBackground),
        labelSmall: AppTextTheme.labelSmall.copyWith(color: _darkOnBackground),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _darkSurface,
        titleTextStyle: AppTextTheme.titleLarge.copyWith(color: _darkOnSurface),
        iconTheme: const IconThemeData(color: _darkOnSurface),
      ),
      buttonTheme: ButtonThemeData(
        buttonColor: _darkPrimary,
        disabledColor: _disabledColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: _darkOnPrimary,
          backgroundColor: _darkPrimary,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _darkPrimary,
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _darkPrimary,
          side: BorderSide(color: _darkPrimary),
          padding: EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 24.0.w),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          textStyle: AppTextTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        contentPadding:
            EdgeInsets.symmetric(vertical: 16.0.h, horizontal: 16.0.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _darkOnSurface.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _darkPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _darkError),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _darkError, width: 1.5),
        ),
        labelStyle: AppTextTheme.bodyMedium
            .copyWith(color: _darkOnSurface.withOpacity(0.6)),
        hintStyle: AppTextTheme.bodyMedium
            .copyWith(color: _darkOnSurface.withOpacity(0.4)),
      ),
      cardTheme: CardTheme(
        elevation: 0,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        margin: EdgeInsets.zero,
        color: _darkSurface,
      ),
      dividerTheme: DividerThemeData(
        color: _darkOnSurface.withOpacity(0.12),
        thickness: 1.0,
        space: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _darkSurface,
        disabledColor: _disabledColor,
        selectedColor: _darkPrimary,
        secondarySelectedColor: _darkSecondary,
        padding: EdgeInsets.symmetric(horizontal: 12.0.w),
        labelStyle: AppTextTheme.labelMedium,
        secondaryLabelStyle:
            AppTextTheme.labelMedium.copyWith(color: _darkOnPrimary),
        brightness: Brightness.dark,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        backgroundColor: _darkOnBackground,
        contentTextStyle:
            AppTextTheme.bodyMedium.copyWith(color: _darkBackground),
        actionTextColor: _darkPrimary,
      ),
    );
  }
}

// ==================== //
// === Theme Extensions === //
// ==================== //

// Custom colors that can be accessed via Theme.of(context).extension<AppColors>()!
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.neutral,
    required this.brandGradient,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color neutral;
  final LinearGradient brandGradient;

  @override
  ThemeExtension<AppColors> copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? neutral,
    LinearGradient? brandGradient,
  }) {
    return AppColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      neutral: neutral ?? this.neutral,
      brandGradient: brandGradient ?? this.brandGradient,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      brandGradient:
          LinearGradient.lerp(brandGradient, other.brandGradient, t)!,
    );
  }

  static const light = AppColors(
    success: _successColor,
    warning: _warningColor,
    info: _infoColor,
    neutral: Color(0xFF9E9E9E),
    brandGradient: LinearGradient(
      colors: [Color(0xFF4A4AE8), Color(0xFF03DAC6)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  static const dark = AppColors(
    success: _successColor,
    warning: _warningColor,
    info: _infoColor,
    neutral: Color(0xFF757575),
    brandGradient: LinearGradient(
      colors: [Color(0xFF7C7CFF), Color(0xFF03DAC6)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}
