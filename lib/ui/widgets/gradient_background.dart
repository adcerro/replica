import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

enum GradientBackgroundColor { okay, warning, danger }

class GradientBackground extends StatelessWidget {
  final Widget child;
  final GradientBackgroundColor color;

  const GradientBackground({
    super.key,
    required this.child,
    this.color = .okay,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final topCircleSize = 288.0;
        final bottomCircleSize = 256.0;
        return Stack(
          children: [
            // 1. Base Gradient Background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  // 160 degrees: starts top-rightish, goes bottom-leftish
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: switch (color) {
                    GradientBackgroundColor.danger => const [
                      AppColors.midnightPlum,
                      Color(0xFFB83A63), // 58% stop (deep Blush Berry)
                      AppColors.peachyCoral,
                    ],
                    GradientBackgroundColor.warning => const [
                      AppColors.midnightPlum,
                      Color(0xFFA85C3A), // 58% stop (warm Peachy Coral)
                      AppColors.honeyStarlight,
                    ],
                    _ => const [
                      AppColors.midnightPlum,
                      AppColors.twilightPlum, // 58% stop
                      AppColors.plumGlow,
                    ],
                  },
                  stops: const [0.0, 0.58, 1.0],
                ),
              ),
            ),
            // 2. Top-Right Circle
            Positioned(
              top: -topCircleSize / 3,
              right: -topCircleSize / 3,
              child: Container(
                width: topCircleSize,
                height: topCircleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cottonCloud.withValues(alpha: 0.05),
                ),
              ),
            ),

            // 3. Bottom-Left Circle
            Positioned(
              bottom: -bottomCircleSize / 3,
              left: -bottomCircleSize / 3,
              child: Container(
                width: bottomCircleSize,
                height: bottomCircleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cottonCloud.withValues(alpha: 0.05),
                ),
              ),
            ),

            // 4. Foreground Content (Centered just like the original landing page)
            SafeArea(child: SizedBox.expand(child: child)),
          ],
        );
      },
    );
  }
}
