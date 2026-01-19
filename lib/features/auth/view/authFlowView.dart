import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/auth/components/CreateAccountPage.dart';
import 'package:creaditsea/features/auth/components/CreatePasswordPage.dart';
import 'package:creaditsea/features/auth/components/FirstSlide.dart';
import 'package:creaditsea/features/auth/components/OTPPage.dart';
import 'package:creaditsea/features/auth/components/SecondSlide.dart';
import 'package:creaditsea/features/auth/components/ThirdSlide.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class AuthFlowView extends StatefulWidget {
  const AuthFlowView({super.key});

  @override
  State<AuthFlowView> createState() => _AuthFlowViewState();
}

class _AuthFlowViewState extends State<AuthFlowView> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _oTPController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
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

  late final List<Widget> _authPages = [
    CreateAccountPage(
      scrollController: _bottomScrollController,
      authController: authController,
      numberController: _numberController,
      onRequestOtp: () async {
        final mobile = _numberController.text.trim();
        if (mobile.isEmpty || mobile.length < 10) {
          showAppDialog(
            context,
            title: 'Warning',
            subtitle: 'Please enter valid mobile number',
            dialogType: DialogType.warning,
          );
          return;
        }

        try {
          final response = await authController.sendOTP(mobile);
          if (response['success'] == true) {
            authController.setMobileNumber(mobile);
            authController.startOtpTimer();

            if (mounted) {
              showAppDialog(
                context,
                title: 'OTP Sent (Dev Only)',
                subtitle: 'Your OTP is: ${response['otp']}',
                dialogType: DialogType.success,
                okButtonText: 'Verify OTP',
                onOk: () {
                  goToPage(1);
                },
              );
            }
          } else {
            if (mounted) {
              showAppDialog(
                context,
                title: 'Error',
                subtitle: response['message'] ?? 'Failed to send OTP',
                dialogType: DialogType.error,
              );
            }
          }
        } catch (e) {
          if (mounted) {
            showAppDialog(
              context,
              title: 'Error',
              subtitle: 'Something went wrong. Please try again.',
              dialogType: DialogType.error,
            );
          }
        }
      },
      onTapSignIn: () {
        context.goNamed(AppRouteNames.login);
      },
    ),
    OTPPage(
      oTPController: _oTPController,
      scrollController: _bottomScrollController,
      authController: authController,
      onTapVerify: () async {
        final otp = _oTPController.text.trim();
        final mobile = authController.mobileNumber.value;

        if (otp.isEmpty) {
          showAppDialog(
            context,
            title: 'Warning',
            subtitle: 'Please Enter OTP',
            dialogType: DialogType.warning,
            okButtonText: 'OK',
            showCancel: false,
          );
          return;
        }

        if (otp.length != 4) {
          showAppDialog(
            context,
            title: 'Warning',
            subtitle: 'Please Enter Valid 4 Digit OTP',
            dialogType: DialogType.warning,
            okButtonText: 'OK',
            showCancel: false,
          );
          return;
        }

        try {
          final response = await authController.verifyOTP(mobile, otp);
          if (response['success'] == true) {
            authController.setOTP(otp);
            authController.stopOtpTimer();

            if (response['isNew'] == true) {
              goToPage(2);
            } else {
              if (mounted) {
                context.goNamed(AppRouteNames.login);
              }
            }
          } else {
            if (mounted) {
              showAppDialog(
                context,
                title: 'Error',
                subtitle: response['message'] ?? 'Invalid OTP',
                dialogType: DialogType.error,
              );
            }
          }
        } catch (e) {
          if (mounted) {
            showAppDialog(
              context,
              title: 'Error',
              subtitle: 'Something went wrong. Please try again.',
              dialogType: DialogType.error,
            );
          }
        }
      },
      onTapBack: () {
        goToPage(0);
      },
    ),
    CreatePasswordPage(
      onProceed: () async {
        final password = _passwordController.text.trim();
        final confirmPassword = _confirmPasswordController.text.trim();
        final mobile = authController.mobileNumber.value;

        if (password.isEmpty) {
          showAppDialog(
            context,
            title: 'Warning',
            subtitle: 'Please enter password',
            dialogType: DialogType.warning,
            okButtonText: 'OK',
            showCancel: false,
          );
          return;
        }

        if (confirmPassword.isEmpty) {
          showAppDialog(
            context,
            title: 'Warning',
            subtitle: 'Please confirm your password',
            dialogType: DialogType.warning,
            okButtonText: 'OK',
            showCancel: false,
          );
          return;
        }

        if (password != confirmPassword) {
          showAppDialog(
            context,
            title: 'Password Mismatch',
            subtitle: 'Password and Confirm Password do not match',
            dialogType: DialogType.error,
            okButtonText: 'OK',
            showCancel: false,
          );
          return;
        }

        try {
          final response = await authController.setPasswordApi(
            mobile,
            password,
            confirmPassword,
          );
          if (response['success'] == true) {
            authController.setPassword(password);
            if (mounted) {
              showAppDialog(
                context,
                title: 'Success',
                subtitle: 'Password set successfully',
                dialogType: DialogType.success,
                onOk: () {
                  context.goNamed(AppRouteNames.login);
                },
              );
            }
          } else {
            if (mounted) {
              showAppDialog(
                context,
                title: 'Error',
                subtitle: response['message'] ?? 'Failed to set password',
                dialogType: DialogType.error,
              );
            }
          }
        } catch (e) {
          if (mounted) {
            showAppDialog(
              context,
              title: 'Error',
              subtitle: 'Something went wrong. Please try again.',
              dialogType: DialogType.error,
            );
          }
        }
      },
      onTapBack: () => goToPage(1),
      authController: authController,
      passwordController: _passwordController,
      confirmPasswordController: _confirmPasswordController,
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
        if (authController.currentPage.value > 0) {
          goToPage(authController.currentPage.value - 1);
        } else {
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
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Stack(
            children: [
              Positioned.fill(
                child: PageView.builder(
                  controller: _slideController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _authSlides.length,
                  itemBuilder: (_, index) => _authSlides[index],
                ),
              ),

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
                                controller: _authPageController,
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
