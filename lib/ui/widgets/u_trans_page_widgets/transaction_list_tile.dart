import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../domain/entities/transaction.dart';
import '../../../ui/controllers/user_controller.dart';
import '../../theme/app_colors.dart';

class TransactionListTile extends StatelessWidget {
  final Color slateColor = AppColors.mutedCloud;
  final Transaction transaction;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  const TransactionListTile({
    super.key,
    required this.transaction,
    this.onEdit,
    this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find();
    final bool isIncome = transaction.value >= 0;
    final int? categoryColor = userController
        .getLoggedUser()!
        .categories[transaction.category]
        ?.color;
    final Color badgeColor = categoryColor != null
        ? Color(categoryColor)
        : (isIncome ? AppColors.mintSpark : AppColors.peachyCoral);

    return ListTile(
      tileColor: AppColors.twilightPlum,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.borderCloud),
        borderRadius: .circular(12),
      ),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: badgeColor.withValues(alpha: 0.3),
          borderRadius: .circular(12),
        ),
        alignment: .center,
        child: Text(
          userController
                  .getLoggedUser()!
                  .categories[transaction.category]
                  ?.icon ??
              '❔',
          style: const TextStyle(fontSize: 20),
        ),
      ),
      title: Text(
        transaction.label,
        style: const TextStyle(color: AppColors.cottonCloud),
      ),
      subtitle: Text(
        transaction.category.isEmpty ? 'Sin categoría' : transaction.category,
        style: TextStyle(color: slateColor),
      ),
      trailing: Row(
        mainAxisSize: .min,
        children: [
          Text(
            transaction.value.abs().toString(),
            style: TextTheme.of(context).bodyMedium?.copyWith(
              fontWeight: .bold,
              color: AppColors.cottonCloud,
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit, color: AppColors.mutedCloud),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete, color: AppColors.peachyCoral),
          ),
        ],
      ),
    );
  }
}
