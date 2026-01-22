import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/app/widget/CustomTextField.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pinput/pinput.dart';

class EmailVerification extends StatefulWidget {
  final String title;
  final VoidCallback onTapVerify;
  final VoidCallback onTapBack;
  final TextEditingController emailController;
  final TextEditingController otpController;
  const EmailVerification({
    super.key,
    required this.title,
    required this.onTapVerify,
    required this.onTapBack,
    required this.emailController,
    required this.otpController,
  });

  @override
  State<EmailVerification> createState() => _EmailVerificationState();
}

class _EmailVerificationState extends State<EmailVerification> {
  final profileController = sl<ProfileController>();
  bool isOtpSent = false;
  bool isEmailVerified = false;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final response = await profileController.getMe();
      if (response['success'] == true || response['status'] == 200) {
        final user = response['data'] ?? response['user'];
        if (user != null) {
          setState(() {
            if (user['email'] != null) {
              widget.emailController.text = user['email'];
            }
            if (user['emailVerified'] == true) {
              isEmailVerified = true;
            }
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching user data in EmailVerification: \$e");
    }
  }

  Future<void> _handleSendOtp() async {
    final email = widget.emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'Please enter a valid email address.',
        dialogType: DialogType.warning,
      );
      return;
    }

    try {
      final response = await profileController.sendEmailOTP(email);
      if (response['status'] == 200 || response['success'] == true) {
        setState(() {
          isOtpSent = true;
        });
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle:
                'OTP sent to your email successfully. ${response['otp'].toString()}',
            dialogType: DialogType.success,
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'Failed to send OTP.',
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

  Future<void> _handleVerifyOtp() async {
    final email = widget.emailController.text.trim();
    final otp = widget.otpController.text.trim();

    if (otp.length != 4) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'Please enter a 4-digit OTP.',
        dialogType: DialogType.warning,
      );
      return;
    }

    try {
      final response = await profileController.verifyEmailOTP(email, otp);
      if (response['status'] == 200 || response['success'] == true) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle: 'Email verified successfully.',
            dialogType: DialogType.success,
            onOk: widget.onTapVerify,
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'OTP verification failed.',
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
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceLg,
        vertical: AppSpacing.spaceMd,
      ),
      children: [
        Gap(AppSpacing.spaceMd),
        Row(
          children: [
            InkWell(
              onTap: widget.onTapBack,
              child: Icon(Icons.arrow_back, size: AppSizes.iconLg),
            ),
            Gap(AppSpacing.spaceXl),
            Text(widget.title, style: AppTextStyle.titleLarge(context)),
            const Spacer(),
          ],
        ),
        Gap(AppSpacing.spaceLg),
        Image.asset(
          height: AppSizes.profileImageXxxl,
          "assets/image/emailIllustration.png",
        ),
        Gap(AppSpacing.spaceLg),

        /// Email Field
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Email ID*", style: AppTextStyle.labelMedium(context)),
                if (isEmailVerified)
                  Text(
                    "Verified",
                    style: AppTextStyle.labelSmall(context).copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
            Gap(AppSpacing.spaceSm),
            CustomTextField(
              controller: widget.emailController,
              hintText: "Enter Your Email ID",
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              enabled: !isOtpSent && !isEmailVerified,
            ),
          ],
        ),

        if (isOtpSent) ...[
          Gap(AppSpacing.spaceMd),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "OTP Verification",
                style: AppTextStyle.labelMedium(context),
              ),
              Gap(AppSpacing.spaceSm),
              Pinput(
                textInputAction: TextInputAction.done,
                controller: widget.otpController,
                length: 4,
                keyboardType: TextInputType.number,
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: AppTextStyle.labelLarge(context),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 1.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: AppTextStyle.labelLarge(context),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 1.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 1.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],

        const Gap(250),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => CustomButton(
              title: isEmailVerified
                  ? "Continue"
                  : (isOtpSent ? "Verify OTP" : "Send OTP"),
              isLoading: profileController.isLoading.value,
              onTap: isEmailVerified
                  ? widget.onTapVerify
                  : (isOtpSent ? _handleVerifyOtp : _handleSendOtp),
            ),
          ),
        ),
      ],
    );
  }
}
