import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../ui/controllers/user_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gradient_background.dart';

class ConfirmationPage extends StatelessWidget {
  const ConfirmationPage({super.key});

  Widget confirmationContainer(
    BuildContext context,
    double income,
    double budget,
  ) {
    TextStyle? leftStyle = TextTheme.of(
      context,
    ).bodySmall?.copyWith(color: AppColors.cottonCloud.withValues(alpha: 0.75));
    TextStyle? rightStyle = TextTheme.of(
      context,
    ).bodyLarge?.copyWith(color: AppColors.cottonCloud);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.twilightPlum.withValues(alpha: 0.65),
        border: Border.all(width: 15, color: Colors.transparent),
      ),
      margin: const EdgeInsets.only(top: 20, bottom: 20),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        spacing: 10,
        children: [
          Column(
            spacing: 10,
            crossAxisAlignment: .start,
            children: [
              Text('Ingresos mensuales:', style: leftStyle),
              Text('Presupuesto:', style: leftStyle),
            ],
          ),
          Expanded(
            child: (Column(
              spacing: 10,
              crossAxisAlignment: .end,
              children: [
                Text('\$ $income', style: rightStyle),
                Text('\$ $budget', style: rightStyle),
              ],
            )),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double income = Get.arguments['income'];
    double budget = Get.arguments['budget'];
    UserController userController = Get.find();
    return Scaffold(
      backgroundColor: AppColors.midnightPlum,
      body: GradientBackground(
        child: Center(
          child: SizedBox(
            width: 320,
            child: Column(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.center,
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
                const SizedBox(height: 10),
                Text(
                  'Intranquilo',
                  style: TextTheme.of(context).titleLarge?.copyWith(
                    color: AppColors.cottonCloud,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Finanzas personales sin estrés',
                  style: TextTheme.of(context).labelLarge?.copyWith(
                    color: AppColors.cottonCloud.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Revisar configuración',
                  style: TextTheme.of(context).labelLarge?.copyWith(
                    color: AppColors.cottonCloud.withValues(alpha: 0.85),
                  ),
                ),
                Text(
                  'Verifica que todo sea correcto antes de empezar',
                  style: TextTheme.of(context).bodySmall?.copyWith(
                    color: AppColors.cottonCloud.withValues(alpha: 0.75),
                  ),
                ),
                confirmationContainer(context, income, budget),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: const Size(320, 56),
                    backgroundColor: AppColors.blushBerry,
                    foregroundColor: AppColors.midnightPlum,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    textStyle: TextTheme.of(
                      context,
                    ).labelLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  onPressed: () async {
                    if (userController.getLoggedUser() == null) {
                      await userController.registerGuest(
                        income: income,
                        budget: budget,
                      );
                    }
                    Get.offAllNamed('/user');
                  },
                  child: const Text('Confirmar y empezar ✓'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: Text(
                    '← Volver',
                    style: TextTheme.of(context).bodyMedium?.copyWith(
                      color: AppColors.cottonCloud.withValues(alpha: 0.8),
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
