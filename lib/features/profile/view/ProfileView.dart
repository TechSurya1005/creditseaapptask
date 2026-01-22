import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/prefs/UserSession.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/loanCalculator/controller/LoanCalulatorController.dart';
import 'package:creaditsea/features/profile/component/EmailVerification.dart';
import 'package:creaditsea/features/profile/component/PersonalDetails.dart';
import 'package:creaditsea/features/profile/component/panVerification.dart';
import 'package:creaditsea/features/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

enum StepStatus { completed, active, pending }

class ProfileView extends StatefulWidget {
  final String routeFrom;
  const ProfileView({super.key, required this.routeFrom});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _panController = TextEditingController();
  late PageController pageController;
  int currentStep = 0;
  int currentStepIndicator = 0;

  late final ProfileController profileController;
  late final LoanCalculatorController loanController;

  @override
  void initState() {
    super.initState();
    profileController = sl<ProfileController>();
    loanController = sl<LoanCalculatorController>();
    pageController = PageController();
    firstLoad();
  }

  Future<void> firstLoad() async {
    try {
      final response = await loanController.getLoanStatus();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        if (response['success'] == true && response['data'] != null) {
          final status = response['data']['status'];

          if (status == 'submitted') {
            setState(() => currentStepIndicator = 1);
          } else if ([
            'under_review',
            'kyc',
            'enach',
            'esign',
            'disbursement',
            'active',
            'rejected',
            'paid',
            'overdue',
          ].contains(status)) {
            setState(() => currentStepIndicator = 2);
          }
        } else if (widget.routeFrom == "loanCalculator") {
          setState(() => currentStepIndicator = 1);
        }
      });
    } catch (e) {
      debugPrint("Error fetching loan status: $e");
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void _handlePanVerificationSuccess() async {
    await firstLoad();
    if (currentStepIndicator == 0) {
      if (mounted) {
        context.goNamed(AppRouteNames.loanCalculator);
      }
    }
  }

  Future<void> _handleAcceptOffer() async {
    final loanId = loanController.loanData.value?['_id'];
    if (loanId == null) {
      showToastFromKey("Loan application data not found.");
      return;
    }

    try {
      final response = await loanController.acceptOffer(loanId);
      if (response['success'] == true || response['status'] == 200) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle: response['message'] ?? 'Offer accepted successfully.',
            dialogType: DialogType.success,
            onOk: () {
              firstLoad(); // Refresh to move to Approval section
            },
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'Failed to accept offer.',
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

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (currentStepIndicator == 2) {
          exit(0);
        }

        if (widget.routeFrom == "loanCalculator") {
          context.pop();
          return;
        }

        if (currentStepIndicator > 0) {
          setState(() {
            currentStepIndicator--;
          });
        } else if (currentStep > 0) {
          pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        } else {
          context.pop();
        }
      },
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Obx(() {
            if (loanController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                Gap(AppSpacing.spaceXxxl),
                _buildStepIndicator(context, currentStepIndicator),
                if (currentStepIndicator == 0)
                  Flexible(
                    child: Container(
                      decoration: AppDecorations.topRoundedContainer(
                        radius: AppSizes.cardRadiusXxl,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 10,
                            color: Colors.grey.shade300,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      child: PageView.builder(
                        controller: pageController,
                        itemCount: 3,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (index) {
                          setState(() {
                            currentStep = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          switch (index) {
                            case 0:
                              return PersonalDetails(
                                title: _getTitle(index),
                                onTapContinue: () {
                                  pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                              );
                            case 1:
                              return EmailVerification(
                                title: _getTitle(index),
                                onTapVerify: () {
                                  pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                onTapBack: () {
                                  pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                emailController: _emailController,
                                otpController: _otpController,
                              );
                            case 2:
                              return PanVerification(
                                title: _getTitle(index),
                                onTapVerify: _handlePanVerificationSuccess,
                                onTapBack: () {
                                  pageController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                panController: _panController,
                              );
                            default:
                              return const SizedBox();
                          }
                        },
                      ),
                    ),
                  )
                else if (currentStepIndicator == 1)
                  _buildOfferSection(context)
                else if (currentStepIndicator == 2)
                  _buildApprovalSection(context),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildOfferSection(BuildContext context) {
    final loanData = loanController.loanData.value;
    final amount = loanData?['principalAmount'] ?? 10000;
    final days = loanData?['tenureDays'] ?? 90;
    final totalPayable = loanData?['totalPayable'] ?? 10600;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Gap(60),
            Text("Our Offerings", style: AppTextStyle.titleLarge(context)),
            const Gap(60),
            Image.asset(height: 200, width: 200, "assets/image/coin.gif"),
            const Gap(60),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(fontSize: 16, color: Colors.black54),
                children: [
                  TextSpan(
                    text: "Congratulations!",
                    style: AppTextStyle.labelMedium(context).copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: " We can offer you ",
                    style: AppTextStyle.labelMedium(context),
                  ),
                  TextSpan(
                    text: "Rs. $amount",
                    style: AppTextStyle.labelMedium(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(
                    text: " Amount Within ",
                    style: AppTextStyle.labelMedium(context),
                  ),
                  TextSpan(
                    text: "30 minutes",
                    style: AppTextStyle.labelMedium(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(
                    text: " for $days days, with a payable amount of ",
                    style: AppTextStyle.labelMedium(context),
                  ),
                  TextSpan(
                    text: "Rs. $totalPayable",
                    style: AppTextStyle.labelMedium(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  TextSpan(
                    text: ". Just with few more steps.",
                    style: AppTextStyle.labelMedium(context),
                  ),
                ],
              ),
            ),
            const Gap(15),
            Text("Proceed further to", style: AppTextStyle.labelLarge(context)),
            const Spacer(),
            CustomButton(title: "Accept offer", onTap: _handleAcceptOffer),
            const Gap(32),
          ],
        ),
      ),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "Personal Details";
      case 1:
        return "Personal Email ID";
      case 2:
        return "Verify PAN Number";
      default:
        return "";
    }
  }

  Widget _buildApprovalSection(BuildContext context) {
    final loanData = loanController.loanData.value;
    final status = loanData?['status'] ?? 'submitted';
    final applicationNo = loanData?['_id'] != null
        ? "#${loanData?['_id'].toString().substring(loanData!['_id'].toString().length - 7).toUpperCase()}"
        : "#CS12323";

    // Map status to colors for steps
    final statusSteps = [
      'submitted',
      'under_review',
      'kyc',
      'enach',
      'esign',
      'disbursement',
    ];

    int currentStatusIndex = statusSteps.indexOf(status);
    if (status == 'active' || status == 'paid') currentStatusIndex = 5;

    Color getColor(int index) {
      if (index < currentStatusIndex) return Colors.green;
      if (index == currentStatusIndex) return AppColors.primary;
      return Colors.grey.shade400;
    }

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.spaceLg),
        decoration: AppDecorations.topRoundedContainer(
          radius: AppSizes.cardRadiusXxl,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.grey.shade300,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    exit(0);
                  },
                  icon: const Icon(Icons.arrow_back),
                ),
                Text(
                  "Application Status",
                  style: AppTextStyle.titleLarge(context),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 48),
              child: Text(
                "Loan application no. $applicationNo",
                style: AppTextStyle.labelSmall(
                  context,
                ).copyWith(color: AppColors.subTitle),
              ),
            ),
            const Gap(24),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildStatusItem(
                      "Application Submitted",
                      getColor(0),
                      Icons.assignment_turned_in_outlined,
                    ),
                    _buildStatusLine(getColor(1)),
                    _buildStatusItem(
                      "Application under Review",
                      getColor(1),
                      Icons.calendar_today_outlined,
                    ),
                    _buildStatusLine(getColor(2)),
                    _buildStatusItem(
                      "E-KYC",
                      getColor(2),
                      Icons.assignment_outlined,
                    ),
                    _buildStatusLine(getColor(3)),
                    _buildStatusItem(
                      "E-Nach",
                      getColor(3),
                      Icons.assignment_outlined,
                    ),
                    _buildStatusLine(getColor(4)),
                    _buildStatusItem(
                      "E-Sign",
                      getColor(4),
                      Icons.assignment_outlined,
                    ),
                    _buildStatusLine(getColor(5)),
                    _buildStatusItem(
                      "Disbursement",
                      getColor(5),
                      Icons.assignment_outlined,
                    ),
                    const Gap(40),
                    Image.asset(
                      height: 80,
                      width: 80,
                      "assets/image/status_eye.png",
                    ),
                    const Gap(16),
                    Text(
                      "Application Under Review",
                      style: AppTextStyle.labelLarge(context),
                    ),
                    const Gap(8),
                    Text(
                      "We’re carefully reviewing your application to ensure everything is in order. Thank you for your patience.",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.labelSmall(
                        context,
                      ).copyWith(color: AppColors.subTitle),
                    ),
                    const Gap(40),
                    CustomButton(
                      title: "Continue",
                      onTap: () {
                        context.goNamed(AppRouteNames.mainHome);
                      },
                    ),
                    const Gap(12),
                    InkWell(
                      onTap: () async {
                        await UserSession.logout();
                        if (mounted) {
                          context.goNamed(AppRouteNames.login);
                        }
                      },
                      child: Container(
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 2,
                            color: AppColors.googleRed,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.cardBackground,
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Logout",
                          style: AppTextStyle.labelMedium(context).copyWith(
                            color: AppColors.googleRed,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const Gap(12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(String title, Color color, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.labelMedium(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: color),
            ),
          ),
          const SizedBox(width: 24), // Balance the icon
        ],
      ),
    );
  }

  Widget _buildStatusLine(Color color) {
    return Container(width: 2, height: 20, color: color.withOpacity(0.5));
  }

  Widget _buildStepItem({
    required BuildContext context,
    required int stepNumber,
    required String title,
    required StepStatus status,
  }) {
    Color circleColor;
    Color textColor;
    Color titleColor;

    switch (status) {
      case StepStatus.completed:
        circleColor = AppColors.successColor;
        textColor = AppColors.textDark;
        titleColor = AppColors.successColor;
        break;
      case StepStatus.active:
        circleColor = AppColors.buttonPrimary;
        textColor = AppColors.textDark;
        titleColor = AppColors.buttonPrimary;
        break;
      case StepStatus.pending:
        circleColor = Colors.grey.shade300;
        textColor = AppColors.text;
        titleColor = AppColors.text;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: circleColor,
          child: Text(
            '$stepNumber',
            style: AppTextStyle.labelMedium(context).copyWith(color: textColor),
          ),
        ),
        Gap(AppSpacing.spaceSm),
        Text(
          title,
          style: AppTextStyle.labelMedium(context).copyWith(color: titleColor),
        ),
      ],
    );
  }

  Widget _buildStepIndicator(BuildContext context, int currentStep) {
    final steps = ['Register', 'Offer', 'Approval'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(steps.length, (index) {
          final status = index < currentStep
              ? StepStatus.completed
              : index == currentStep
              ? StepStatus.active
              : StepStatus.pending;

          return _buildStepItem(
            context: context,
            stepNumber: index + 1,
            title: steps[index],
            status: status,
          );
        }),
      ),
    );
  }
}
