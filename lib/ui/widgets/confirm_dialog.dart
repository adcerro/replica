import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class ConfirmDialog extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onAccept;
  const ConfirmDialog({
    super.key,
    required this.title,
    required this.subtitle,
    this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: .all(10),
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          spacing: 10,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              size: MediaQuery.sizeOf(context).height / 6,
              color: AppColors.blushBerry,
            ),
            Text(title),
            Text(
              subtitle,
              style: TextTheme.of(context).bodySmall
                  ?.copyWith(fontWeight: .bold),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.blushBerry,
                      foregroundColor: AppColors.midnightPlum,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(12),
                      ),
                    ),
                    onPressed: onAccept,
                    child: const Text("Si"),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.peachyCoral,
                      foregroundColor: AppColors.midnightPlum,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(12),
                      ),
                    ),
                    child: const Text("No"),
                    onPressed: () => Get.back(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
