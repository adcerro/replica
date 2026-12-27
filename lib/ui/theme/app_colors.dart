import 'package:material_ui/material_ui.dart';

/// Brand color tokens for Intranquilo (dark-mode first).
abstract final class AppColors {
  // Core brand & dark-mode surfaces
  /// Primary dark-mode canvas, icon base, and dark ink on bright fills.
  static const Color midnightPlum = Color(0xFF251C3D);

  /// Elevated dark-mode cards, bottom sheets, nav bar, and icon glow.
  static const Color twilightPlum = Color(0xFF332754);

  /// Soft elevated surface for inputs, chips, and nested controls in dark mode.
  static const Color raisedPlum = Color(0xFF3E3066);

  /// Dark-mode primary text (and soft light-mode canvas).
  static const Color cottonCloud = Color(0xFFFAF7FC);

  // Expressive accents
  /// Income, positive balance, savings growth, and progress bars.
  static const Color mintSpark = Color(0xFF35C9A8);

  /// Signature brand pop, primary buttons/FAB, active tabs, highlights.
  static const Color blushBerry = Color(0xFFF25F8D);

  /// Expenses, outflows, bills, and budget warnings (without stressful red).
  static const Color peachyCoral = Color(0xFFFF8A65);

  /// Goals, streaks, milestones, badges, and celebratory trend arrows.
  static const Color honeyStarlight = Color(0xFFFFD166);

  // Supporting plum-tinted neutrals & gradient stops
  static const Color plumGlow = Color(0xFF7C63C1);
  static const Color mutedCloud = Color(0xB3FAF7FC);
  static const Color softCloudTint = Color(0x14FAF7FC);
  static const Color chipCloudTint = Color(0x24FAF7FC);
  static const Color borderCloud = Color(0x1FFAF7FC);
  static const Color dividerCloud = Color(0x1AFAF7FC);
  static const Color shadowDark = Color(0x52120D21);
  static const Color deepCanvas = Color(0xFF1B142E);

  // Light-mode supporting neutrals (retained for AppTheme.light)
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color mutedPlum = Color(0x96251C3D);
  static const Color surfaceTint = Color(0x0D251C3D);
  static const Color chipTint = Color(0x1A251C3D);
  static const Color borderPlum = Color(0x1F251C3D);
  static const Color dividerPlum = Color(0x14251C3D);
  static const Color shadowPlum = Color(0x14251C3D);
}
