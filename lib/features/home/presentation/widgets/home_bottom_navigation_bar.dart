import 'package:flutter/material.dart';
import 'package:fruits_hub/features/home/domain/entities/home_bottom_bar_entity.dart';
import 'package:fruits_hub/features/home/presentation/widgets/home_nav_bar_item.dart';

class HomeBottomNavigationBar extends StatefulWidget {
  const HomeBottomNavigationBar({super.key});

  @override
  State<HomeBottomNavigationBar> createState() =>
      _HomeBottomNavigationBarState();
}

class _HomeBottomNavigationBarState extends State<HomeBottomNavigationBar> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -2),
            color: Colors.black12,
            blurRadius: 9,
          ),
        ],
      ),
      child: Row(
        children: homeBottomBarItems.asMap().entries.map((e) {
          var index = e.key;
          var entity = e.value;
          return Expanded(
            flex: _selectedIndex == index ? 5 : 4,
            child: HomeNavBarItem(
              isSelected: _selectedIndex == index,
              homeBottomBarEntity: entity,
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
