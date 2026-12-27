import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final enabledBorder = OutlineInputBorder(
    borderSide: BorderSide(
      color: AppColors.cottonCloud.withValues(alpha: 0.35),
    ),
    borderRadius: BorderRadius.circular(12),
  );
  final focusedBorder = OutlineInputBorder(
    borderSide: const BorderSide(color: AppColors.cottonCloud),
    borderRadius: BorderRadius.circular(12),
  );
  final TextAlign textAlign;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  CustomTextField({
    super.key,
    required this.hintText,
    this.textAlign = TextAlign.start,
    this.controller,
    this.keyboardType,
    this.inputFormatters,
  });
  @override
  Widget build(BuildContext context) {
    final inputHintStyle = TextTheme.of(context).labelSmall?.copyWith(
      color: AppColors.cottonCloud.withValues(alpha: 0.45),
      fontSize: 14,
    );
    final inputTextStyle = TextTheme.of(
      context,
    ).labelSmall?.copyWith(color: AppColors.cottonCloud, fontSize: 14);
    return TextField(
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      controller: controller,
      textAlign: textAlign,
      cursorColor: AppColors.cottonCloud,
      style: inputTextStyle,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: inputHintStyle,
        enabledBorder: enabledBorder,
        focusedBorder: focusedBorder,
        filled: true,
        fillColor: AppColors.cottonCloud.withValues(alpha: 0.13),
        hoverColor: AppColors.cottonCloud.withValues(alpha: 0.13),
      ),
    );
  }
}
