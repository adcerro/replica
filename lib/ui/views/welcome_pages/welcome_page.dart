import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gradient_background.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.midnightPlum,
      body: GradientBackground(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.cottonCloud),
              ),
              child: const Icon(
                Icons.bar_chart_rounded,
                color: AppColors.cottonCloud,
                size: 70,
              ),
            ),
            Text(
              'Intranquilo',
              style: TextTheme.of(context).displayLarge?.copyWith(
                color: AppColors.cottonCloud,
                fontSize: 40,
                fontWeight: FontWeight(700),
              ),
            ),
            Text(
              'Tu espacio financiero,\nen paz',
              style: TextTheme.of(context).displaySmall?.copyWith(
                color: AppColors.cottonCloud.withValues(alpha: 0.8),
                fontSize: 18,
                fontWeight: FontWeight(500),
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              'Registra, protege y entiende\ntus finanzas personales.',
              style: TextTheme.of(context).bodySmall?.copyWith(
                color: AppColors.cottonCloud.withValues(alpha: 0.75),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(360, 50),
                backgroundColor: AppColors.blushBerry,
                foregroundColor: AppColors.midnightPlum,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                textStyle: TextTheme.of(context).labelLarge?.copyWith(
                  fontWeight: FontWeight(700),
                  fontSize: 16,
                ),
              ),
              onPressed: () {
                Get.toNamed('/welcome_info');
              },
              child: const Text('Empezar →'),
            ),
          ],
        ),
      ),
    );
  }
}
