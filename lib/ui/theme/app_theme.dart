import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Material 3 themes derived from [AppColors].
abstract final class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.blushBerry,
      onPrimary: AppColors.midnightPlum,
      primaryContainer: AppColors.twilightPlum,
      onPrimaryContainer: AppColors.cottonCloud,
      secondary: AppColors.mintSpark,
      onSecondary: AppColors.midnightPlum,
      secondaryContainer: Color(0xFFD6F5EE),
      onSecondaryContainer: AppColors.midnightPlum,
      tertiary: AppColors.honeyStarlight,
      onTertiary: AppColors.midnightPlum,
      error: AppColors.peachyCoral,
      onError: AppColors.midnightPlum,
      surface: AppColors.cottonCloud,
      onSurface: AppColors.midnightPlum,
      onSurfaceVariant: AppColors.mutedPlum,
      outline: AppColors.borderPlum,
      outlineVariant: AppColors.dividerPlum,
      shadow: AppColors.shadowPlum,
      surfaceContainerLowest: AppColors.pureWhite,
      surfaceContainerLow: AppColors.cottonCloud,
      surfaceContainer: AppColors.cottonCloud,
      surfaceContainerHigh: Color(0xFFF1ECF7),
      surfaceContainerHighest: Color(0xFFE8E0F2),
    );

    final textTheme = GoogleFonts.geistTextTheme().apply(
      bodyColor: AppColors.midnightPlum,
      displayColor: AppColors.midnightPlum,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cottonCloud,
      primaryColor: AppColors.midnightPlum,
      primaryColorLight: AppColors.mintSpark,
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cottonCloud,
        foregroundColor: AppColors.midnightPlum,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.cottonCloud,
        surfaceTintColor: Colors.transparent,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerPlum,
        thickness: 0.75,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.blushBerry,
        foregroundColor: AppColors.midnightPlum,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.mintSpark,
        linearTrackColor: AppColors.chipTint,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.midnightPlum),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.cottonCloud.withValues(alpha: 0.96),
        indicatorColor: AppColors.blushBerry,
        shadowColor: AppColors.shadowPlum,
        surfaceTintColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.midnightPlum);
          }
          return const IconThemeData(color: AppColors.mutedPlum);
        }),
      ),
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.blushBerry,
      onPrimary: AppColors.midnightPlum,
      primaryContainer: AppColors.twilightPlum,
      onPrimaryContainer: AppColors.cottonCloud,
      secondary: AppColors.mintSpark,
      onSecondary: AppColors.midnightPlum,
      tertiary: AppColors.honeyStarlight,
      onTertiary: AppColors.midnightPlum,
      error: AppColors.peachyCoral,
      onError: AppColors.midnightPlum,
      surface: AppColors.midnightPlum,
      onSurface: AppColors.cottonCloud,
      onSurfaceVariant: Color(0xB3FAF7FC),
      outline: Color(0x33FAF7FC),
      outlineVariant: Color(0x1FFAF7FC),
      surfaceContainerLowest: Color(0xFF1B142E),
      surfaceContainerLow: AppColors.midnightPlum,
      surfaceContainer: AppColors.twilightPlum,
      surfaceContainerHigh: Color(0xFF3E3066),
      surfaceContainerHighest: Color(0xFF4A3A78),
    );

    final textTheme =
        GoogleFonts.geistTextTheme(
          ThemeData(brightness: Brightness.dark).textTheme,
        ).apply(
          bodyColor: AppColors.cottonCloud,
          displayColor: AppColors.cottonCloud,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.midnightPlum,
      primaryColor: AppColors.blushBerry,
      primaryColorLight: AppColors.mintSpark,
      textTheme: textTheme,
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.twilightPlum,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
