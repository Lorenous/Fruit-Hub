import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:fruits_hub/core/utils/app_colors.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/core/widgets/custom_button.dart';
import 'package:fruits_hub/features/on_boarding/presentation/widgets/page_view_item.dart';

class OnBoardingPageView extends StatelessWidget {
  const OnBoardingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            children: [
              PageViewItem(
                image: AppImages.imagesImageitem1,
                backgroundImage: AppImages.imagesBackgrounditem1,
                subTitle:
                    'اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.',
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('مرحبًا بك في ', style: AppTextStyles.bold23),
                    Text(
                      'HUB',
                      style: AppTextStyles.bold23.copyWith(
                        color: AppColors.secondry,
                      ),
                    ),
                    Text(
                      'Fruit',
                      style: AppTextStyles.bold23.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              PageViewItem(
                image: AppImages.imagesImageitem2,
                backgroundImage: AppImages.imagesBackgrounditem2,
                subTitle:
                    'نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية',
                title: Text('ابحث وتسوق', style: AppTextStyles.bold23),
              ),
            ],
          ),
        ),
        DotsIndicator(
          dotsCount: 2,
          decorator: DotsDecorator(
            activeColor: AppColors.primary,
            color: AppColors.primary.withAlpha(127),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 42),
          child: CustomButton(text: 'ابدأ الآن', onPressed: () {}),
        ),
      ],
    );
  }
}
