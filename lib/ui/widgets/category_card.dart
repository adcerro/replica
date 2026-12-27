import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class CategoryCard extends StatelessWidget {
  final Color foregroundColor;
  final String emojiIcon;
  final String title;
  final double spent;
  final double budget;

  final bool hideAmounts;
  const CategoryCard({
    super.key,
    required this.foregroundColor,
    this.emojiIcon = '',
    required this.title,
    required this.spent,
    required this.budget,

    this.hideAmounts = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.twilightPlum,
        border: .fromLTRB(
          top: BorderSide(width: 2, color: foregroundColor),
          right: BorderSide(width: .25, color: foregroundColor),
          left: BorderSide(width: .25, color: foregroundColor),
          bottom: BorderSide(width: .25, color: foregroundColor),
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 10,
        children: [
          Row(
            spacing: 10,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: foregroundColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.all(5),
                child: Text(
                  emojiIcon,
                  style: TextTheme.of(context).headlineSmall,
                ),
              ),
              Text(
                title,
                style: TextTheme.of(context).labelLarge
                    ?.copyWith(fontWeight: .bold),
              ),
            ],
          ),
          Text.rich(
            style: TextTheme.of(context).bodyMedium,
            TextSpan(
              text: hideAmounts ? '****' : '\$ $spent',
              style: TextStyle(fontWeight: .bold),
              children: [
                TextSpan(
                  text: hideAmounts ? '' : ' / \$ $budget',
                  style: TextStyle(fontWeight: .normal),
                ),
              ],
            ),
          ),
          LinearProgressIndicator(
            value: spent / budget,
            color: AppColors.mintSpark,
            borderRadius: BorderRadius.circular(12),
            minHeight: 10,
            backgroundColor: AppColors.chipCloudTint,
          ),
        ],
      ),
    );
  }
}
