import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:svg_flutter/svg.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.svgIcon,
  });
  final void Function() onPressed;
  final String text, svgIcon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
        side: const BorderSide(color: Color(0xffDDDFDF), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(svgIcon),
          const Spacer(flex: 2),
          Text(
            text,
            style: AppTextStyles.semiBold16.copyWith(color: AppColors.mainText),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}
