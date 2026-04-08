import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:svg_flutter/svg.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [SvgPicture.asset(AppImages.imagesSplashPlant)],
        ),
        SvgPicture.asset(AppImages.imagesLogo, height: 178),
        SvgPicture.asset(AppImages.imagesSplashBottom, fit: BoxFit.cover),
      ],
    );
  }
}
