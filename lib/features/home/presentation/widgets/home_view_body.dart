import 'package:flutter/material.dart';
import 'package:fruits_hub/features/home/presentation/widgets/best_sell_grid_view.dart';
import 'package:fruits_hub/features/home/presentation/widgets/best_sell_heading.dart';
import 'package:fruits_hub/features/home/presentation/widgets/custom_search_feild.dart';
import 'package:fruits_hub/features/home/presentation/widgets/featured_list.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: CustomSearchFeild(),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: SizedBox(height: 160, child: FeaturedList()),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: BestSellHeading(),
              ),
              SizedBox(height: 8),
            ],
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(left: 16, right: 16, bottom: 24),
          sliver: BestSellGridView(),
        ),
      ],
    );
  }
}
