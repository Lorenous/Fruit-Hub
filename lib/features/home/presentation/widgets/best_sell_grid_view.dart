import 'package:flutter/material.dart';
import 'package:fruits_hub/features/home/presentation/widgets/best_sell_item.dart';

class BestSellGridView extends StatelessWidget {
  const BestSellGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 16,
        mainAxisSpacing: 8,
        crossAxisCount: 2,
        childAspectRatio: 163 / 214,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return const BestSellItem();
      },
    );
  }
}
