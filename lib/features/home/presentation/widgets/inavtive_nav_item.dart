import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

class InactiveNavItem extends StatelessWidget {
  final String image;
  final String label;

  const InactiveNavItem({super.key, required this.label, required this.image});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(image, width: 20);
  }
}
