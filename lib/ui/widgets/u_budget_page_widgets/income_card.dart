import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../theme/app_colors.dart';

class IncomeCard extends StatelessWidget {
  final bool editMode;
  final double income;
  final Color slateColor = AppColors.mutedCloud;
  final VoidCallback? onEditClicked;
  final VoidCallback? onExitClicked;
  final ValueSetter<double>? onSaveClicked;

  const IncomeCard({
    super.key,
    this.income = 0,
    this.editMode = false,
    this.onEditClicked,
    this.onExitClicked,
    this.onSaveClicked,
  });
  Widget normalBuild(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'INGRESOS MENSUALES',
              style: TextTheme.of(
                context,
              ).labelSmall?.copyWith(color: slateColor),
            ),
            TextButton(
              onPressed: onEditClicked,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.mintSpark,
                textStyle: TextTheme.of(
                  context,
                ).labelSmall?.copyWith(fontWeight: .bold),
              ),
              child: const Text('Editar'),
            ),
          ],
        ),
        Text(
          '\$ $income',
          style: TextTheme.of(
            context,
          ).headlineSmall?.copyWith(fontWeight: .bold),
        ),
      ],
    );
  }

  Widget editBuild(BuildContext context) {
    TextEditingController incomeController = TextEditingController();
    final enabledBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.borderCloud),
      borderRadius: BorderRadius.circular(12),
    );
    final focusedBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.mintSpark, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    );
    return Column(
      spacing: 15,
      children: [
        Row(
          spacing: 5,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.mintSpark,
                borderRadius: .circular(14),
              ),
              height: 15,
              width: 5,
            ),
            Text(
              'INGRESOS MENSUALES',
              style: TextTheme.of(
                context,
              ).labelSmall?.copyWith(color: slateColor),
            ),
          ],
        ),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: TextField(
                keyboardType: .number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: incomeController,
                decoration: InputDecoration(
                  enabledBorder: enabledBorder,
                  focusedBorder: focusedBorder,
                  hintText: income.toString(),
                  filled: true,
                  fillColor: AppColors.raisedPlum,
                  focusColor: AppColors.raisedPlum,
                ),
              ),
            ),
            TextButton(
              style: TextButton.styleFrom(
                padding: .all(20),
                foregroundColor: AppColors.midnightPlum,
                backgroundColor: AppColors.mintSpark,
                shape: RoundedRectangleBorder(borderRadius: .circular(12)),
              ),
              onPressed: () =>
                  onSaveClicked!(double.parse(incomeController.text)),
              child: const Text('Guardar'),
            ),
            IconButton(
              style: IconButton.styleFrom(foregroundColor: slateColor),
              onPressed: onExitClicked,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .all(15),
      padding: .all(15),
      decoration: BoxDecoration(
        color: AppColors.twilightPlum,
        borderRadius: .circular(14),
        border: Border.all(color: AppColors.borderCloud),
      ),
      child: editMode ? editBuild(context) : normalBuild(context),
    );
  }
}
