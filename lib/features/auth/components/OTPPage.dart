import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pinput/pinput.dart';

class OTPPage extends StatefulWidget {
  final ScrollController scrollController;
  final VoidCallback onTapVerify;
  final VoidCallback onTapBack;
  final AuthController authController;
  final TextEditingController oTPController;

  const OTPPage({
    super.key,
    required this.scrollController,
    required this.authController,
    required this.onTapVerify,
    required this.onTapBack,
    required this.oTPController,
  });

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: widget.scrollController,
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: EdgeInsets.all(AppSpacing.spaceLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: widget.onTapBack,
                    child: Icon(
                      Icons.arrow_back,
                      size: AppSizes.iconLg,
                      color: AppColors.subTitle,
                    ),
                  ),
                  Spacer(),
                  Text("Enter Otp", style: AppTextStyle.titleLarge(context)),
                  Spacer(),
                ],
              ),

              Gap(AppSpacing.spaceLg),

              /// Mobile Number
              Text(
                "Verify OTP, Sent on +91 ${widget.authController.mobileNumber.toString()}",
                style: AppTextStyle.labelMedium(context),
              ),
              Gap(AppSpacing.spaceMd),

              Pinput(
                textInputAction: TextInputAction.done,
                controller: widget.oTPController,
                length: 4,
                keyboardType: TextInputType.number,
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: AppTextStyle.labelLarge(context),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 1.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: AppTextStyle.labelLarge(context),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 1.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: TextStyle(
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

              Gap(AppSpacing.spaceLg),
              Obx(() {
                return Text(
                  widget.authController.formattedOtpTime,
                  style: AppTextStyle.labelSmall(context),
                );
              }),

              Gap(AppSpacing.spaceLg),

              /// Verify OTP Button (ONLY)
              Obx(() {
                return CustomButton(
                  isLoading: widget.authController.isLoading.value,
                  title: widget.authController.isOtpExpired.value
                      ? "OTP Expired"
                      : "Verify OTP",
                  backgroundColor: widget.authController.isOtpExpired.value
                      ? Colors.grey
                      : AppColors.buttonPrimary,
                  onTap:
                      (widget.authController.isOtpExpired.value ||
                          widget.authController.isLoading.value)
                      ? null
                      : widget.onTapVerify,
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
