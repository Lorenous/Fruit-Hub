import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/features/home/presentation/views/best_sell_view.dart';

class BestSellHeading extends StatelessWidget {
  const BestSellHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('الأكثر مبيعًا', style: AppTextStyles.bold16),
        InkWell(
          onTap: () => Navigator.pushNamed(context, BestSellView.routeName),
          child: const Text('المزيد', style: AppTextStyles.regular13),
        ),
      ],
    );
  }
}
