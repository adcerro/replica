import 'package:material_ui/material_ui.dart';
import '../../theme/app_colors.dart';

class NoTransactionContainer extends StatelessWidget {
  final VoidCallback? onCreate;
  final Color slateColor = AppColors.mutedCloud;
  const NoTransactionContainer({super.key, this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.twilightPlum,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderCloud),
      ),
      margin: const EdgeInsets.all(15),
      height: MediaQuery.sizeOf(context).height / 4,
      child: Column(
        mainAxisAlignment: .center,
        spacing: 10,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.honeyStarlight,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(10),
            child: Text('📋', style: TextTheme.of(context).headlineSmall),
          ),
          Text(
            'Aún no hay movimientos',
            style: TextTheme.of(
              context,
            ).labelLarge?.copyWith(color: slateColor),
          ),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: AppColors.blushBerry,
              foregroundColor: AppColors.midnightPlum,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: onCreate,
            child: Text(
              'Agregar el primero',
              style: TextTheme.of(context).labelLarge?.copyWith(
                fontWeight: .bold,
                color: AppColors.midnightPlum,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
