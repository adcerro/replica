import 'package:intranquilo/ui/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/widgets/u_info_page_widgets/custom_expansion_tile.dart';

class DataExpansionTile extends CustomExpansionTile {
  final VoidCallback? onDownload;
  final VoidCallback? onImport;
  final VoidCallback? onDelete;
  const DataExpansionTile({
    super.key,
    this.onDownload,
    this.onImport,
    this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    TextStyle? labelStyle = TextTheme.of(context).labelMedium
        ?.copyWith(color: super.slateColor, fontWeight: .bold);
    ButtonStyle im_ex_style = TextButton.styleFrom(
      backgroundColor: AppColors.blushBerry,
      foregroundColor: AppColors.midnightPlum,
      shape: RoundedRectangleBorder(borderRadius: .circular(12)),
    );
    ButtonStyle del_style = TextButton.styleFrom(
      backgroundColor: AppColors.peachyCoral,
      foregroundColor: AppColors.midnightPlum,
      shape: RoundedRectangleBorder(borderRadius: .circular(12)),
    );
    return CustomExpansionTile(
      title: 'Datos y Cuenta',
      emojiIcon: '📊',
      expandedCrossAxisAlignment: .stretch,
      children: [
        Text("Exportar datos", style: labelStyle),
        TextButton(
          child: Text("Descargar CSV"),
          onPressed: onDownload,
          style: im_ex_style,
        ),
        Divider(),
        Text("Importar datos", style: labelStyle),
        TextButton(
          child: Text("Importar CSV"),
          onPressed: onImport,
          style: im_ex_style,
        ),
        Divider(),
        Text("Borrar datos", style: labelStyle),
        TextButton(
          child: Text("Eliminar datos"),
          onPressed: onDelete,
          style: del_style,
        ),
      ],
    );
  }
}
