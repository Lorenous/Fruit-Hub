import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/core/widgets/fruit_item.dart';

class BestSellViewBody extends StatelessWidget {
  const BestSellViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Text('الأكثر مبيعًا', style: AppTextStyles.bold16),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 16,
                mainAxisSpacing: 8,
                crossAxisCount: 2,
                childAspectRatio: 163 / 214,
              ),
              itemCount: 10,
              itemBuilder: (context, index) {
                return const FruitItem();
              },
            ),
          ),
        ],
      ),
    );
  }
}
