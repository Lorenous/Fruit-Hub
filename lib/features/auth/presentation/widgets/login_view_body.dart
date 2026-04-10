import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/widgets/custom_button.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/custom_text_form_feild.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/dont_have_account.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/forgot_password.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/or_section.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/social_login_button.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 64),
            const CustomTextFormFeild(hintText: 'البريد الإلكتروني'),
            SizedBox(height: 16),
            const CustomTextFormFeild(
              hintText: 'كلمة المرور',
              suffixIcon: Padding(
                padding: EdgeInsets.only(left: 24),
                child: Icon(
                  Icons.visibility,
                  color: AppColors.secText,
                  size: 24,
                ),
              ),
            ),
            SizedBox(height: 16),
            const ForgotPassword(),
            SizedBox(height: 32),
            CustomButton(text: 'تسجيل الدخول', onPressed: () {}),
            SizedBox(height: 32),
            const DontHaveAccount(),
            SizedBox(height: 32),
            const OrSection(),
            SizedBox(height: 16),
            SocialLoginButton(
              text: 'تسجيل بواسطة جوجل',
              svgIcon: AppImages.imagesGoogle,
              onPressed: () {},
            ),
            SizedBox(height: 16),
            SocialLoginButton(
              text: 'تسجيل بواسطة أبل',
              svgIcon: AppImages.imagesApple,
              onPressed: () {},
            ),
            SizedBox(height: 16),
            SocialLoginButton(
              text: 'تسجيل بواسطة فيسبوك',
              svgIcon: AppImages.imagesFacebook,
              onPressed: () {},
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
