import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub/core/helper_functions/custom_error_snack_bar.dart';
import 'package:fruits_hub/core/widgets/custom_button.dart';
import 'package:fruits_hub/features/auth/presentation/cubits/signup/signup_cubit.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/already_have_account.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/custom_text_form_feild.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/password_feild.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/terms_and_conditions.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  late String name, email, password;
  late bool isTermsAccepted = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              const SizedBox(height: 64),
              CustomTextFormFeild(
                hintText: 'الاسم كامل',
                onSaved: (value) => name = value!,
              ),
              const SizedBox(height: 16),
              CustomTextFormFeild(
                hintText: 'البريد الإلكتروني',
                onSaved: (value) => email = value!,
              ),
              const SizedBox(height: 16),
              PasswordFeild(onSaved: (value) => password = value!),
              const SizedBox(height: 16),
              TermsAndConditions(onChanged: (value) => isTermsAccepted = value),

              const SizedBox(height: 32),
              CustomButton(
                text: 'إنشاء حساب جديد',
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    isTermsAccepted == true
                        ? context.read<SignupCubit>().signup(
                            email: email,
                            password: password,
                            name: name,
                          )
                        : buildErrorSnackBar(
                            context,
                            'يجب الموافقة على الشروط والأحكام لإنشاء حساب جديد',
                          );
                  }
                },
              ),
              const SizedBox(height: 26),
              const AlreadyHaveAccount(),
            ],
          ),
        ),
      ),
    );
  }
}
