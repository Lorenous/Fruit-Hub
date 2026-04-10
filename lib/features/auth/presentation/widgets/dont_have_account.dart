import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/features/auth/presentation/views/signup_view.dart';

class DontHaveAccount extends StatelessWidget {
  const DontHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'لا تملك حساب؟ ',
          style: AppTextStyles.semiBold16.copyWith(color: AppColors.secText),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, SignupView.routeName);
          },
          child: Text(
            'قم بإنشاء حساب',
            style: AppTextStyles.semiBold16.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
