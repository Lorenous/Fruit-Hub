import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/widgets/custom_button.dart';
import 'package:fruits_hub/features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/custom_text_form_feild.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/dont_have_account.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/forgot_password.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/or_section.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/password_feild.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/social_login_button.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late String email, password;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const SizedBox(height: 64),
              CustomTextFormFeild(
                hintText: 'البريد الإلكتروني',
                onSaved: (value) {
                  email = value!;
                },
              ),
              const SizedBox(height: 16),
              PasswordFeild(
                onSaved: (value) {
                  password = value!;
                },
              ),
              const SizedBox(height: 16),
              const ForgotPassword(),
              const SizedBox(height: 32),
              CustomButton(
                text: 'تسجيل الدخول',
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    context.read<SigninCubit>().signin(
                      email: email,
                      password: password,
                    );
                  }
                },
              ),
              const SizedBox(height: 32),
              const DontHaveAccount(),
              const SizedBox(height: 32),
              const OrSection(),
              const SizedBox(height: 16),
              SocialLoginButton(
                text: 'تسجيل بواسطة جوجل',
                svgIcon: AppImages.imagesGoogle,
                onPressed: () {
                  context.read<SigninCubit>().signInWithGoogle();
                },
              ),
              const SizedBox(height: 16),
              Platform.isIOS
                  ? Column(
                      children: [
                        SocialLoginButton(
                          text: 'تسجيل بواسطة أبل',
                          svgIcon: AppImages.imagesApple,
                          onPressed: () {},
                        ),
                        const SizedBox(height: 16),
                      ],
                    )
                  : const SizedBox(),
              SocialLoginButton(
                text: 'تسجيل بواسطة فيسبوك',
                svgIcon: AppImages.imagesFacebook,
                onPressed: () {
                  context.read<SigninCubit>().signInWithFacebook();
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
