import 'package:flutter/material.dart';
import 'package:fruits_hub/core/services/firebase_auth_service.dart';
import 'package:fruits_hub/core/services/shared_prefs_service.dart';
import 'package:fruits_hub/core/utils/app_images.dart';
import 'package:fruits_hub/features/auth/presentation/views/login_view.dart';
import 'package:fruits_hub/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:svg_flutter/svg.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();
    excuteNavigation();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [SvgPicture.asset(AppImages.imagesSplashPlant)],
        ),
        SvgPicture.asset(AppImages.imagesLogo, height: 178),
        SvgPicture.asset(AppImages.imagesSplashBottom, fit: BoxFit.cover),
      ],
    );
  }

  void excuteNavigation() {
    Future.delayed(const Duration(seconds: 3), () {
      var isLogged = FirebaseAuthService().isLoggedIn();
      Navigator.pushReplacementNamed(
        // ignore: use_build_context_synchronously
        context,
        SharedPrefsService.getOnBoardingSeen()
            ? isLogged
                  ? LoginView.routeName
                  : LoginView.routeName
            : OnBoardingView.routeName,
      );
    });
  }
}
