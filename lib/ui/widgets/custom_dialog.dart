import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class CustomDialog extends StatelessWidget {
  final Text title;
  final Text subtitle;
  final Widget leading;
  const CustomDialog({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog();
  }
}
