import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';

class OrSection extends StatelessWidget {
  const OrSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xffDDDFDF), thickness: 1)),
        SizedBox(width: 16),
        Text('أو', style: AppTextStyles.semiBold16),
        SizedBox(width: 16),
        Expanded(child: Divider(color: Color(0xffDDDFDF), thickness: 1)),
      ],
    );
  }
}
