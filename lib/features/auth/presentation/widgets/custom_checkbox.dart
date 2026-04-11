import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:svg_flutter/svg_flutter.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.onChanged,
    required this.isChecked,
  });
  final bool isChecked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged(!isChecked);
      },
      child: AnimatedContainer(
        padding: const EdgeInsets.all(2),
        width: 24,
        height: 24,
        duration: const Duration(milliseconds: 120),
        decoration: BoxDecoration(
          color: isChecked ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isChecked ? Colors.transparent : const Color(0xffDDDFDF),
          ),
        ),
        child: isChecked ? SvgPicture.asset(AppImages.imagesCheck) : null,
      ),
    );
  }
}
