import 'package:flutter/material.dart';
import 'package:fruits_hub/core/services/shared_prefs_service.dart';
import 'package:fruits_hub/core/utils/app_text_styles.dart';
import 'package:fruits_hub/features/auth/presentation/views/login_view.dart';
import 'package:svg_flutter/svg.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    required this.image,
    required this.backgroundImage,
    required this.subTitle,
    required this.title,
    required this.isVisibleSkip,
  });

  final String image, backgroundImage, subTitle;
  final Widget title;
  final bool isVisibleSkip;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill),
              ),
              Positioned(
                bottom: 16,
                right: 0,
                left: 0,
                child: SvgPicture.asset(image, height: 250),
              ),
              Visibility(
                visible: isVisibleSkip,
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: InkWell(
                    onTap: () {
                      SharedPrefsService.setOnBoardingSeen();
                      Navigator.pushReplacementNamed(
                        context,
                        LoginView.routeName,
                      );
                    },
                    child: const Text('تخط'),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 64),
        title,
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Text(
            subTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold13,
          ),
        ),
      ],
    );
  }
}
