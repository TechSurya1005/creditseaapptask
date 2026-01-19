import 'package:creaditsea/app/constants/AppImages.dart';
import 'package:creaditsea/app/constants/AppKeys.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/core/prefs/PrefsHelper.dart';
import 'package:creaditsea/features/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    // 2-second delay
    await Future.delayed(const Duration(seconds: 2));

    // Check login status
    bool? isLoggedIn = await PrefsHelper.getBool(AppKeys.isLoggedIn);
    String? token = await PrefsHelper.getString(AppKeys.userLoginToken);

    if (isLoggedIn == true && token != null) {
      // Sync token with DioClient
      sl<DioClient>().updateHeader(token, "91");

      try {
        final profileController = sl<ProfileController>();
        final response = await profileController.getMe();

        if (response['success'] == true) {
          if (mounted) {
            context.pushReplacementNamed(AppRouteNames.profile);
          }
          return;
        } else {
          // Token mismatch or invalid session
          await PrefsHelper.clear();
        }
      } catch (e) {
        // If unauthorized (401), clear and restart auth flow
        if (e.toString().contains("401")) {
          await PrefsHelper.clear();
        } else {
          // For other errors (like network), we might still want to let them in
          // if they were already logged in.
          if (mounted) {
            context.pushReplacementNamed(AppRouteNames.profile);
          }
          return;
        }
      }
    }

    if (mounted) {
      // Navigate to auth flow if not logged in or verification failed
      context.pushReplacementNamed(AppRouteNames.authFlowView);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: AppSpacing.spaceXl),
              child: Image.asset(
                height: AppSizes.profileImageLg,
                width: AppSizes.profileImageLg,
                AppImages.appLogo,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.spaceXxxxl),
            child: Center(
              child: Image.asset(
                width: AppSizes.profileImageXxl,
                AppImages.appLogoText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
