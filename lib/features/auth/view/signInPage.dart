import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/auth/components/FirstSlide.dart';
import 'package:creaditsea/features/auth/components/SecondSlide.dart';
import 'package:creaditsea/features/auth/components/SignInPageComponent.dart';
import 'package:creaditsea/features/auth/components/ThirdSlide.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // Top slider
  final PageController _slideController = PageController();

  // Bottom content
  final PageController _authPageController = PageController();
  final ScrollController _bottomScrollController = ScrollController();

  final DraggableScrollableController _draggableController =
      DraggableScrollableController();

  late final AuthController authController;

  @override
  void initState() {
    super.initState();
    authController = sl<AuthController>();
  }

  void goToPage(int index) {
    authController.currentPage.value = index;
    _slideController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    _authPageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _handleSignIn() async {
    final mobile = _numberController.text.trim();
    final password = _passwordController.text.trim();

    try {
      final response = await authController.login(mobile, password);
      if (response['success'] == true) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle: 'Logged in successfully',
            dialogType: DialogType.success,
            onOk: () {
              context.goNamed(AppRouteNames.profile, extra: "signin");
            },
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'Login failed',
            dialogType: DialogType.error,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        showAppDialog(
          context,
          title: 'Error',
          subtitle: 'An error occurred. Please try again.',
          dialogType: DialogType.error,
        );
      }
    }
  }

  late final List<Widget> _authPages = [
    SignInPageComponent(
      scrollController: _bottomScrollController,
      authController: authController,
      numberController: _numberController,
      passwordController: _passwordController,
      onTapSignIn: _handleSignIn,
      onTapSignUp: () {
        context.goNamed(AppRouteNames.authFlowView);
      },
    ),
  ];

  late final List<Widget> _authSlides = [
    SafeArea(child: FirstSlide(pageController: _slideController, pageCount: 3)),
    SafeArea(
      child: SecondSlide(pageController: _slideController, pageCount: 3),
    ),
    SafeArea(child: ThirdSlide(pageController: _slideController, pageCount: 3)),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          animType: AnimType.scale,
          title: 'Exit App',
          desc: 'Do you want to exit this app?',
          btnCancelOnPress: () {},
          btnOkOnPress: () {
            exit(0);
          },
        ).show();
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Stack(
            children: [
              /// 🔼 TOP SLIDES
              Positioned.fill(
                child: PageView.builder(
                  controller: _slideController,
                  scrollDirection: Axis.horizontal,
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: _authSlides.length,
                  itemBuilder: (_, index) => _authSlides[index],
                ),
              ),

              /// 🔽 BOTTOM SHEET
              Positioned.fill(
                child: DraggableScrollableSheet(
                  controller: _draggableController,
                  initialChildSize: 0.5,
                  minChildSize: 0.5,
                  maxChildSize: 0.9,
                  snap: true,
                  snapSizes: const [0.5, 0.9],
                  builder: (_, __) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppSizes.cardRadiusLg),
                        ),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0075FF), Color(0xFF00A676)],
                        ),
                      ),
                      child: Column(
                        children: [
                          Gap(AppSpacing.spaceMd),
                          Expanded(
                            child: Container(
                              decoration: AppDecorations.topRoundedContainer(
                                radius: AppSizes.cardRadiusLg,
                                color: AppColors.cardBackground,
                              ),
                              child: PageView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _authPages.length,
                                itemBuilder: (_, index) => _authPages[index],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
