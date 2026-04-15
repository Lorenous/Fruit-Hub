import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:svg_flutter/svg.dart';

AppBar buildHomeAppBar() {
  return AppBar(
    actionsPadding: const EdgeInsets.only(left: 16),
    actions: [
      CircleAvatar(
        radius: 18,
        backgroundColor: const Color(0xffEEF8ED),
        child: SvgPicture.asset(AppImages.imagesNotification),
      ),
    ],
    title: ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        'صباح الخير !..',
        style: AppTextStyles.regular16.copyWith(color: AppColors.secText),
      ),
      subtitle: Text(
        'أحمد مصطفي',
        style: AppTextStyles.bold16.copyWith(color: AppColors.mainText),
      ),
      leading: Image.asset(AppImages.imagesProfile),
    ),
  );
}
