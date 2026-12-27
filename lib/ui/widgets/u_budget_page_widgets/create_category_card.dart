import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../ui/widgets/u_budget_page_widgets/icon_modal_sheet.dart';
import '../../theme/app_colors.dart';

class CreateCategoryCard extends StatefulWidget {
  const CreateCategoryCard({
    super.key,
    this.onCancelPressed,
    this.onAddCategory,
  });

  final VoidCallback? onCancelPressed;
  final ValueSetter<Map<String, String>>? onAddCategory;

  @override
  State<StatefulWidget> createState() => _CreateCategoryCardState();
}

class _CreateCategoryCardState extends State<CreateCategoryCard> {
  final Color slateColor = AppColors.mutedCloud;
  String selectedIcon = '💳';
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final enabledBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.borderCloud),
      borderRadius: BorderRadius.circular(12),
    );
    final focusedBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.blushBerry, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    );
    return Container(
      margin: .symmetric(horizontal: 15),
      padding: .all(15),
      decoration: BoxDecoration(
        color: AppColors.twilightPlum,
        borderRadius: .circular(14),
        border: Border.all(color: AppColors.borderCloud),
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: .stretch,
        children: [
          Text(
            'NUEVO BOLSILLO',
            style: TextTheme.of(
              context,
            ).labelSmall?.copyWith(color: slateColor, fontWeight: .bold),
          ),
          Row(
            spacing: 10,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: slateColor.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(borderRadius: .circular(12)),
                  fixedSize: Size(45, 45),
                ),
                onPressed: () {
                  showModalBottomSheet(
                    backgroundColor: AppColors.twilightPlum,
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return IconModalSheet(
                        onSelectedIcon: (value) {
                          setState(() {
                            selectedIcon = value;
                          });
                        },
                      );
                    },
                  );
                },
                child: Stack(
                  clipBehavior: .none,
                  alignment: .bottomEnd,
                  children: [
                    Center(
                      child: Text(
                        selectedIcon,
                        style: TextTheme.of(context).headlineSmall,
                      ),
                    ),
                    Positioned(
                      top: 30,
                      left: 30,
                      child: CircleAvatar(
                        backgroundColor: AppColors.blushBerry,
                        radius: 10,
                        child: Text(
                          '✎',
                          style: TextTheme.of(
                            context,
                          ).labelSmall?.copyWith(color: AppColors.midnightPlum),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    hintText: 'Nombre (ej. Transporte)',
                    hintStyle: TextTheme.of(context).labelLarge,
                    enabledBorder: enabledBorder,
                    focusedBorder: focusedBorder,
                    filled: true,
                    fillColor: AppColors.raisedPlum,
                    focusColor: AppColors.raisedPlum,
                  ),
                ),
              ),
            ],
          ),
          TextField(
            controller: _budgetController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              hintText: 'Presupuesto (ej. 4000)',
              hintStyle: TextTheme.of(context).labelLarge,
              enabledBorder: enabledBorder,
              focusedBorder: focusedBorder,
              filled: true,
              fillColor: AppColors.raisedPlum,
              focusColor: AppColors.raisedPlum,
            ),
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.midnightPlum,
                    backgroundColor: AppColors.blushBerry,
                    shape: RoundedRectangleBorder(borderRadius: .circular(12)),
                  ),
                  onPressed: () {
                    widget.onAddCategory?.call({
                      'icon': selectedIcon,
                      'name': _nameController.text,
                      'budget': _budgetController.text,
                    });
                  },
                  child: Text('Agregar'),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: slateColor,
                  textStyle: TextTheme.of(
                    context,
                  ).labelLarge?.copyWith(fontWeight: .bold),
                ),
                onPressed: widget.onCancelPressed,
                child: Text('Cancelar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
