import 'package:intranquilo/ui/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/widgets/u_info_page_widgets/custom_expansion_tile.dart';

class LegalExpansionTile extends CustomExpansionTile {
  const LegalExpansionTile({super.key});
  @override
  Widget build(BuildContext context) {
    TextStyle? labelStyle = TextTheme.of(context).labelMedium
        ?.copyWith(color: super.slateColor, fontWeight: .bold);
    return CustomExpansionTile(
      title: 'Legal',
      emojiIcon: '⚖️',
      expandedCrossAxisAlignment: .stretch,
      children: [
        Text("Política de privacidad", style: labelStyle),
        TextButton(
          child: Text("Ver política completa"),
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: AppColors.blushBerry,
            foregroundColor: AppColors.midnightPlum,
            shape: RoundedRectangleBorder(borderRadius: .circular(12)),
          ),
        ),
        Divider(),
        Text("Términos y condiciones", style: labelStyle),
        TextButton(
          child: Text("Ver términos"),
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: AppColors.blushBerry,
            foregroundColor: AppColors.midnightPlum,
            shape: RoundedRectangleBorder(borderRadius: .circular(12)),
          ),
        ),
      ],
    );
  }
}
