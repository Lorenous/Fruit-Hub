import 'package:flutter/material.dart';
import 'package:fruits_hub/features/home/presentation/widgets/build_home_app_bar.dart';
import 'package:fruits_hub/features/home/presentation/widgets/home_bottom_navigation_bar.dart';
import 'package:fruits_hub/features/home/presentation/widgets/home_view_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String routeName = 'home-view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildHomeAppBar(),
      body: const HomeViewBody(),
      bottomNavigationBar: const HomeBottomNavigationBar(),
    );
  }
}
