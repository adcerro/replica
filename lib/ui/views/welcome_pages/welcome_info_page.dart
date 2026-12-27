import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../ui/widgets/custom_card.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gradient_background.dart';

class WelcomeInfoPage extends StatelessWidget {
  const WelcomeInfoPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cardLeadingStyle = TextTheme.of(context).displaySmall;
    final cardTitleStyle = TextTheme.of(context).titleMedium?.copyWith(
      color: AppColors.cottonCloud,
      fontWeight: FontWeight(600),
      fontSize: 14,
    );
    final cardSubtitleStyle = TextTheme.of(context).bodySmall?.copyWith(
      color: AppColors.cottonCloud.withValues(alpha: 0.75),
      fontSize: 12,
    );
    return Scaffold(
      backgroundColor: AppColors.midnightPlum,
      body: GradientBackground(
        child: Center(
          child: SizedBox(
            width: 360,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                Text(
                  'Lo que vas a lograr',
                  style: TextTheme.of(context).displayLarge?.copyWith(
                    color: AppColors.cottonCloud,
                    fontSize: 28,
                    fontWeight: FontWeight(700),
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Simple, seguro y solo tuyo',
                  style: TextTheme.of(context).labelSmall?.copyWith(
                    color: AppColors.cottonCloud.withValues(alpha: 0.75),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                CustomCard(
                  leading: Text('🔒', style: cardLeadingStyle),
                  title: Text('Tus datos, protegidos', style: cardTitleStyle),
                  subtitle: Text(
                    'Solo tú accedes a tu información financiera',
                    style: cardSubtitleStyle,
                    maxLines: 3,
                  ),
                ),
                CustomCard(
                  leading: Text('📊', style: cardLeadingStyle),
                  title: Text('Claridad real', style: cardTitleStyle),
                  subtitle: Text(
                    'Entiende a dónde va tu dinero cada mes',
                    style: cardSubtitleStyle,
                  ),
                ),
                CustomCard(
                  leading: Text('💚', style: cardLeadingStyle),
                  title: Text('Tranquilidad duradera', style: cardTitleStyle),
                  subtitle: Text(
                    'Sin sorpresas, sin estrés a fin de mes',
                    style: cardSubtitleStyle,
                  ),
                ),
                const SizedBox(height: 10),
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
                    Get.toNamed('/start', arguments: {'register': true});
                  },
                  child: const Text('Crear mi cuenta →'),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.cottonCloud,
                  ),
                  onPressed: () {
                    Get.toNamed('/start', arguments: {'register': false});
                  },
                  child: Text(
                    'Ya tengo cuenta',
                    style: TextTheme.of(context).bodySmall?.copyWith(
                      color: AppColors.cottonCloud.withValues(alpha: 0.7),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
