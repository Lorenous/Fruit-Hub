import 'package:flutter/material.dart';
import 'package:fruits_hub/features/home/domain/entities/home_bottom_bar_entity.dart';

import 'avtive_nav_item.dart';
import 'inavtive_nav_item.dart';

class HomeNavBarItem extends StatelessWidget {
  final bool isSelected;
  final void Function()? onTap;
  final HomeBottomBarEntity homeBottomBarEntity;
  const HomeNavBarItem({
    super.key,
    required this.isSelected,
    required this.homeBottomBarEntity,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: isSelected
          ? ActiveNavItem(
              label: homeBottomBarEntity.label,
              image: homeBottomBarEntity.activeImage,
            )
          : InactiveNavItem(
              label: homeBottomBarEntity.label,
              image: homeBottomBarEntity.inActiveImage,
            ),
    );
  }
}
