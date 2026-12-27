import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class CustomCard extends StatelessWidget {
  final Text title;
  final Text subtitle;
  final Widget leading;
  const CustomCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.cottonCloud.withValues(alpha: 0.12)),
        borderRadius: BorderRadius.circular(14),
      ),
      color: AppColors.twilightPlum.withValues(alpha: 0.55),
      child: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            leading,
            Expanded(
              child: Column(
                spacing: 10,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [title, subtitle],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
