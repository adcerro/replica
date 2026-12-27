import 'package:material_ui/material_ui.dart';
import '../../theme/app_colors.dart';

class CustomExpansionTile extends StatelessWidget {
  final Color slateColor = AppColors.mutedCloud;
  final String title;
  final String emojiIcon;
  final List<Widget> children;
  final CrossAxisAlignment expandedCrossAxisAlignment;
  const CustomExpansionTile({
    super.key,
    this.title = '',
    this.emojiIcon = '',
    this.children = const [],
    this.expandedCrossAxisAlignment = .center,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(10),
      child: ExpansionTile(
        childrenPadding: .all(10),
        title: Text(
          title,
          style: TextTheme.of(context).bodyLarge?.copyWith(
            fontWeight: .bold,
            color: AppColors.cottonCloud,
          ),
        ),
        subtitle: Text(
          'Haz clic para expandir/contraer',
          style: TextTheme.of(context).bodySmall?.copyWith(color: slateColor),
        ),
        collapsedIconColor: AppColors.blushBerry,
        iconColor: AppColors.blushBerry,
        collapsedBackgroundColor: AppColors.twilightPlum,
        backgroundColor: AppColors.twilightPlum,
        collapsedShape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderCloud),
          borderRadius: .circular(14),
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderCloud),
          borderRadius: .circular(14),
        ),
        leading: Container(
          decoration: BoxDecoration(
            color: AppColors.raisedPlum,
            borderRadius: .circular(12),
          ),
          padding: .all(5),
          child: Text(emojiIcon, style: TextTheme.of(context).headlineSmall),
        ),
        expandedCrossAxisAlignment: expandedCrossAxisAlignment,
        children: children,
      ),
    );
  }
}
