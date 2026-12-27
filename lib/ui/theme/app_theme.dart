import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Material 3 themes derived from [AppColors].
///
/// [dark] is the primary theme for Intranquilo.
abstract final class AppTheme {
  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.blushBerry,
      onPrimary: AppColors.midnightPlum,
      primaryContainer: AppColors.twilightPlum,
      onPrimaryContainer: AppColors.cottonCloud,
      secondary: AppColors.mintSpark,
      onSecondary: AppColors.midnightPlum,
      secondaryContainer: Color(0xFF1E4A45),
      onSecondaryContainer: AppColors.cottonCloud,
      tertiary: AppColors.honeyStarlight,
      onTertiary: AppColors.midnightPlum,
      error: AppColors.peachyCoral,
      onError: AppColors.midnightPlum,
      surface: AppColors.midnightPlum,
      onSurface: AppColors.cottonCloud,
      onSurfaceVariant: AppColors.mutedCloud,
      outline: AppColors.borderCloud,
      outlineVariant: AppColors.dividerCloud,
      shadow: AppColors.shadowDark,
      surfaceContainerLowest: AppColors.deepCanvas,
      surfaceContainerLow: AppColors.midnightPlum,
      surfaceContainer: AppColors.twilightPlum,
      surfaceContainerHigh: AppColors.raisedPlum,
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
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightPlum,
        foregroundColor: AppColors.cottonCloud,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.twilightPlum,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: AppColors.blushBerry,
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.twilightPlum,
        surfaceTintColor: Colors.transparent,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.twilightPlum,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: AppColors.midnightPlum,
        headerForegroundColor: AppColors.cottonCloud,
        dayForegroundColor: const WidgetStatePropertyAll(AppColors.cottonCloud),
        todayForegroundColor: const WidgetStatePropertyAll(
          AppColors.honeyStarlight,
        ),
        todayBorder: const BorderSide(color: AppColors.honeyStarlight),
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.mintSpark,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.mutedCloud,
        ),
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.twilightPlum),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          side: const WidgetStatePropertyAll(
            BorderSide(color: AppColors.borderCloud),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.twilightPlum,
        surfaceTintColor: Colors.transparent,
        textStyle: textTheme.bodyMedium?.copyWith(color: AppColors.cottonCloud),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderCloud),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerCloud,
        thickness: 0.75,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.blushBerry,
        foregroundColor: AppColors.midnightPlum,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.mintSpark,
        linearTrackColor: AppColors.chipCloudTint,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.cottonCloud),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.twilightPlum,
        indicatorColor: AppColors.blushBerry,
        shadowColor: AppColors.shadowDark,
        surfaceTintColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.midnightPlum);
          }
          return const IconThemeData(color: AppColors.mutedCloud);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: isSelected ? AppColors.cottonCloud : AppColors.mutedCloud,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.mutedCloud),
        labelStyle: textTheme.bodyMedium?.copyWith(color: AppColors.mutedCloud),
      ),
      listTileTheme: const ListTileThemeData(
        textColor: AppColors.cottonCloud,
        iconColor: AppColors.mutedCloud,
      ),
      expansionTileTheme: const ExpansionTileThemeData(
        textColor: AppColors.cottonCloud,
        collapsedTextColor: AppColors.cottonCloud,
        iconColor: AppColors.blushBerry,
        collapsedIconColor: AppColors.blushBerry,
        backgroundColor: AppColors.twilightPlum,
        collapsedBackgroundColor: AppColors.twilightPlum,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.twilightPlum,
        contentTextStyle: TextStyle(color: AppColors.cottonCloud),
      ),
    );
  }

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
}
