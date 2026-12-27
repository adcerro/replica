import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/route_manager.dart';
import 'package:loggy/loggy.dart';
import '../../../ui/widgets/custom_text_field.dart';
import '../../theme/app_colors.dart';
import '../../widgets/gradient_background.dart';

class IncomePage extends StatelessWidget {
  const IncomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final incomeFieldController = TextEditingController();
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
                  '¿Cuánto recibes al mes?',
                  style: TextTheme.of(context).labelLarge?.copyWith(
                    color: AppColors.cottonCloud.withValues(alpha: 0.85),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 15, bottom: 15),
                  child: Form(
                    child: CustomTextField(
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      keyboardType: TextInputType.number,
                      controller: incomeFieldController,
                      hintText: '2000000',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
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
                  onPressed: () {
                    logInfo('Income set as ${incomeFieldController.text}');
                    Get.toNamed(
                      '/budget',
                      arguments: {
                        'income': incomeFieldController.text.isEmpty
                            ? 0.0
                            : double.parse(incomeFieldController.text),
                      },
                    );
                  },
                  child: const Text('Continuar →'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    logInfo('Income set as 0');
                    Get.toNamed('/budget', arguments: {'income': 0.0});
                  },
                  child: Text(
                    'Continuar sin ingresos',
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
