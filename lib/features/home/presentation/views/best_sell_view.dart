import 'package:flutter/material.dart';
import 'package:fruits_hub/core/widgets/custom_app_bar.dart';
import 'package:fruits_hub/core/widgets/notification_widget.dart';
import 'package:fruits_hub/features/home/presentation/widgets/best_sell_view_body.dart';

class BestSellView extends StatelessWidget {
  const BestSellView({super.key});
  static const String routeName = 'best-sell-view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildCustomAppBar(
        context,
        text: 'الأكثر مبيعًا',
        actions: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: NotificationWidget(),
          ),
        ],
      ),
      body: const BestSellViewBody(),
    );
  }
}
