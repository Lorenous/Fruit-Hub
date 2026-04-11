import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/features/auth/presentation/widgets/custom_text_form_feild.dart';

class PasswordFeild extends StatefulWidget {
  const PasswordFeild({super.key, required this.onSaved});
  final void Function(String? value) onSaved;
  @override
  State<PasswordFeild> createState() => _PasswordFeildState();
}

class _PasswordFeildState extends State<PasswordFeild> {
  bool isPasswordHidden = true;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormFeild(
      hintText: 'كلمة المرور',
      obscureText: isPasswordHidden,
      onSaved: widget.onSaved,
      suffixIcon: Padding(
        padding: const EdgeInsets.only(left: 24),
        child: InkWell(
          onTap: () {
            setState(() {
              isPasswordHidden = !isPasswordHidden;
            });
          },
          child: isPasswordHidden
              ? const Icon(
                  Icons.visibility_off,
                  color: AppColors.secText,
                  size: 24,
                )
              : const Icon(
                  Icons.visibility,
                  color: AppColors.secText,
                  size: 24,
                ),
        ),
      ),
    );
  }
}
