import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/app/widget/CustomTextField.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CreatePasswordPage extends StatelessWidget {
  final AuthController authController;
  final VoidCallback onProceed;
  final VoidCallback onTapBack;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  const CreatePasswordPage({
    super.key,
    required this.onProceed,
    required this.onTapBack,
    required this.authController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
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
                    onTap: onTapBack,
                    child: Icon(
                      Icons.arrow_back,
                      size: AppSizes.iconLg,
                      color: AppColors.subTitle,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Create a password",
                    style: AppTextStyle.titleLarge(context),
                  ),
                  Spacer(),
                ],
              ),
              Gap(AppSpacing.spaceLg),
              Text("Enter Password", style: AppTextStyle.labelMedium(context)),
              Gap(AppSpacing.spaceMd),
              CustomTextField(
                controller: passwordController,
                obscureText: true,
                type: TextFieldType.password,
                hintText: "Enter Password",
                maxLength: 16,
                onChanged: authController.setPassword,
                textInputAction: TextInputAction.done,
              ),
              Gap(AppSpacing.spaceMd),
              Text(
                "Enter Confirm Password",
                style: AppTextStyle.labelMedium(context),
              ),
              Gap(AppSpacing.spaceMd),
              CustomTextField(
                controller: confirmPasswordController,
                obscureText: true,
                type: TextFieldType.password,
                hintText: "Confirm Password",
                maxLength: 16,
                onChanged: authController.setConfirmPassword,
                textInputAction: TextInputAction.done,
              ),
              Gap(AppSpacing.spaceLg),
              Obx(() {
                bool canProceed =
                    authController.password.value.isNotEmpty &&
                    authController.password.value ==
                        authController.confirmPassword.value;

                return CustomButton(
                  isLoading: authController.isLoading.value,
                  title: "Proceed",
                  backgroundColor: canProceed
                      ? AppColors.buttonPrimary
                      : Colors.grey,
                  onTap: (canProceed && !authController.isLoading.value)
                      ? onProceed
                      : null,
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
