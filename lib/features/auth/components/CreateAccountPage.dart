import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/app/widget/CustomTextField.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CreateAccountPage extends StatefulWidget {
  final TextEditingController numberController;
  final ScrollController scrollController;
  final VoidCallback onRequestOtp;
  final VoidCallback onTapSignIn;
  final AuthController authController;

  const CreateAccountPage({
    super.key,
    required this.scrollController,
    required this.authController,
    required this.onRequestOtp,
    required this.onTapSignIn,
    required this.numberController,
  });

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  @override
  void initState() {
    widget.numberController.addListener(() {
      if (widget.numberController.text.isEmpty &&
          widget.authController.isVerify.value) {
        widget.authController.isVerify.value = false;
      }
    });
    super.initState();
  }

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
              Center(
                child: Text(
                  textAlign: TextAlign.center,
                  "Welcome to Credit Sea!",
                  style: AppTextStyle.titleLarge(context),
                ),
              ),

              Gap(AppSpacing.spaceLg),

              /// Mobile Number
              Text("Mobile Number", style: AppTextStyle.labelMedium(context)),
              Gap(AppSpacing.spaceMd),

              CustomTextField(
                controller: widget.numberController,
                type: TextFieldType.phone,
                hintText: "Enter your mobile number",
                maxLength: 10,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.done,
              ),

              Gap(AppSpacing.spaceLg),

              /// Terms & Conditions
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (widget.numberController.text.isNotEmpty) {
                        if (widget.numberController.text.length != 10) {
                          showAppDialog(
                            context,
                            title: 'Warning',
                            subtitle: 'Please Enter Valid Number First',
                            dialogType: DialogType.warning,
                            okButtonText: 'OK',
                            showCancel: false,
                          );
                        } else {
                          widget.authController.isVerify.toggle();
                        }
                      } else {
                        showAppDialog(
                          context,
                          title: 'Warning',
                          subtitle: 'Please Enter Number First',
                          dialogType: DialogType.warning,
                          okButtonText: 'OK',
                          showCancel: false,
                        );
                      }
                    },
                    child: Obx(() {
                      return Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: widget.authController.isVerify.value
                              ? Colors.green
                              : Colors.transparent,
                          border: Border.all(
                            color: widget.authController.isVerify.value
                                ? Colors.green
                                : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: widget.authController.isVerify.value
                            ? const Icon(
                                Icons.check,
                                size: 18,
                                color: Colors.white,
                              )
                            : null,
                      );
                    }),
                  ),
                  Gap(AppSpacing.spaceMd),
                  Expanded(
                    child: Text(
                      "By continuing, you agree to our Terms & Conditions",
                      style: AppTextStyle.labelSmall(context),
                    ),
                  ),
                ],
              ),

              Gap(AppSpacing.spaceLg),

              /// Request OTP Button (ONLY)
              Obx(() {
                return CustomButton(
                  isLoading: widget.authController.isLoading.value,
                  title: "Request OTP",
                  backgroundColor: widget.authController.isVerify.value
                      ? AppColors.buttonPrimary
                      : Colors.grey,
                  onTap:
                      (widget.authController.isVerify.value &&
                          !widget.authController.isLoading.value)
                      ? widget.onRequestOtp
                      : null,
                );
              }),
              Gap(AppSpacing.spaceXxxxl),

              InkWell(
                onTap: widget.onTapSignIn,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      "Existing User? Sign in",
                      style: AppTextStyle.labelMedium(
                        context,
                      ).copyWith(color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
