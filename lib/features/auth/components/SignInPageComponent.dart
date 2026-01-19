import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/app/widget/CustomTextField.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class SignInPageComponent extends StatefulWidget {
  final TextEditingController numberController;
  final TextEditingController passwordController;
  final ScrollController scrollController;
  final VoidCallback onTapSignIn;
  final VoidCallback onTapSignUp;
  final AuthController authController;

  const SignInPageComponent({
    super.key,
    required this.scrollController,
    required this.authController,
    required this.onTapSignIn,
    required this.onTapSignUp,
    required this.numberController,
    required this.passwordController,
  });

  @override
  State<SignInPageComponent> createState() => _SignInPageComponentState();
}

class _SignInPageComponentState extends State<SignInPageComponent> {
  bool isEnabled = false;

  @override
  void initState() {
    super.initState();

    widget.numberController.addListener(_updateButtonState);
    widget.passwordController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    final enable =
        widget.numberController.text.trim().length == 10 &&
        widget.passwordController.text.trim().isNotEmpty;

    if (enable != isEnabled) {
      setState(() {
        isEnabled = enable;
      });
    }
  }

  @override
  void dispose() {
    widget.numberController.removeListener(_updateButtonState);
    widget.passwordController.removeListener(_updateButtonState);
    super.dispose();
  }

  void _validateAndSignIn(BuildContext context) {
    final mobile = widget.numberController.text.trim();
    final password = widget.passwordController.text.trim();

    if (mobile.isEmpty) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        animType: AnimType.scale,
        title: 'Warning',
        desc: 'Please enter your mobile number.',
        btnOkOnPress: () {},
      ).show();
      return;
    }

    if (mobile.length != 10) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        animType: AnimType.scale,
        title: 'Warning',
        desc: 'Mobile number must be 10 digits.',
        btnOkOnPress: () {},
      ).show();
      return;
    }

    if (password.isEmpty) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        animType: AnimType.scale,
        title: 'Warning',
        desc: 'Please enter your password.',
        btnOkOnPress: () {},
      ).show();
      return;
    }

    // All validations passed → call actual sign in
    widget.onTapSignIn();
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
                  "Please enter your credentials",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.titleLarge(context),
                ),
              ),
              Gap(AppSpacing.spaceMd),

              /// Mobile Number
              Text("Mobile Number", style: AppTextStyle.labelMedium(context)),
              Gap(AppSpacing.spaceMd),
              CustomTextField(
                controller: widget.numberController,
                type: TextFieldType.phone,
                hintText: "Enter your mobile number",
                maxLength: 10,
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              Gap(AppSpacing.spaceMd),

              /// Password
              Text("Enter password", style: AppTextStyle.labelMedium(context)),
              Gap(AppSpacing.spaceMd),
              CustomTextField(
                controller: widget.passwordController,
                obscureText: true,
                type: TextFieldType.password,
                hintText: "Enter Password",
                maxLength: 16,
                textInputAction: TextInputAction.done,
              ),
              Gap(AppSpacing.spaceLg),

              /// Login Button with validation
              Obx(
                () => CustomButton(
                  title: "Sign In",
                  isLoading: widget.authController.isLoading.value,
                  backgroundColor: isEnabled
                      ? AppColors.buttonPrimary
                      : Colors.grey,
                  onTap: isEnabled && !widget.authController.isLoading.value
                      ? () => _validateAndSignIn(context)
                      : null,
                ),
              ),
              Gap(AppSpacing.spaceXxxl),

              /// Sign Up redirect
              InkWell(
                onTap: widget.onTapSignUp,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "New to CreditSea? Create an account",
                      textAlign: TextAlign.center,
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
