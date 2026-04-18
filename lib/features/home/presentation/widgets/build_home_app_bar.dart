import 'package:flutter/material.dart';
import 'package:fruits_hub/core/helper_functions/get_user.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/core/widgets/notification_widget.dart';

AppBar buildHomeAppBar() {
  return AppBar(
    actionsPadding: const EdgeInsets.only(left: 16),
    actions: [const NotificationWidget()],
    title: ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        'صباح الخير !..',
        style: AppTextStyles.regular16.copyWith(color: AppColors.secText),
      ),
      subtitle: Text(
        getUser().name,
        style: AppTextStyles.bold16.copyWith(color: AppColors.mainText),
      ),
      leading: Image.asset(AppImages.imagesProfile),
    ),
  );
}
