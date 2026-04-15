import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:svg_image_provider/svg_image_provider.dart';

class FeaturedItem extends StatelessWidget {
  const FeaturedItem({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.widthOf(context);
    return AspectRatio(
      aspectRatio: 2.4,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: width * 0.4,
            child: Image.asset(AppImages.imagesMelon, fit: BoxFit.cover),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            width: width / 2,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: SvgImageProvider(AppImages.imagesFeaturedBackground),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'عروض العيد',
                  style: AppTextStyles.regular13.copyWith(color: Colors.white),
                ),
                Text(
                  'خصم 25%',
                  style: AppTextStyles.bold19.copyWith(color: Colors.white),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(4),
                    ),
                  ),
                  child: Text(
                    'تسوق الان',
                    style: AppTextStyles.bold13.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
