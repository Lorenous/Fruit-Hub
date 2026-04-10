import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/features/auth/presentation/views/login_view.dart';
import 'package:fruits_hub/features/auth/presentation/views/signup_view.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'تمتلك بالفعل حساب؟ ',
          style: AppTextStyles.semiBold16.copyWith(color: AppColors.secText),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, LoginView.routeName);
          },
          child: Text(
            'تسجيل دخول',
            style: AppTextStyles.semiBold16.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
