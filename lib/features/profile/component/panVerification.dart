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
import 'package:awesome_dialog/awesome_dialog.dart';

class PanVerification extends StatefulWidget {
  final String title;
  final VoidCallback onTapVerify;
  final VoidCallback onTapBack;
  final TextEditingController panController;
  const PanVerification({
    super.key,
    required this.title,
    required this.onTapVerify,
    required this.onTapBack,
    required this.panController,
  });

  @override
  State<PanVerification> createState() => _PanVerificationState();
}

class _PanVerificationState extends State<PanVerification> {
  final profileController = sl<ProfileController>();
  bool isPanVerified = false;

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
            if (user['pan'] != null) {
              widget.panController.text = user['pan'];
            }
            if (user['panVerified'] == true) {
              isPanVerified = true;
            }
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching user data in PanVerification: \$e");
    }
  }

  Future<void> _handleVerifyPan() async {
    final pan = widget.panController.text.trim().toUpperCase();

    // Simple PAN validation regex (10 characters: 5 letters, 4 digits, 1 letter)
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');

    if (pan.isEmpty) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'Please enter your PAN number.',
        dialogType: DialogType.warning,
      );
      return;
    }

    if (pan.length != 10) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'PAN number must be exactly 10 characters.',
        dialogType: DialogType.warning,
      );
      return;
    }

    if (!panRegex.hasMatch(pan)) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'Please enter a valid PAN number format (e.g., ABCDE1234F).',
        dialogType: DialogType.warning,
      );
      return;
    }

    try {
      final response = await profileController.verifyPan(pan);
      if (response['status'] == 200 || response['success'] == true) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle: 'PAN verified successfully.',
            dialogType: DialogType.success,
            onOk: widget.onTapVerify,
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'PAN verification failed.',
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
        Image.asset(height: AppSizes.profileImageXxxl, "assets/image/card.png"),
        Gap(AppSpacing.spaceLg),

        /// PAN Field
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Enter Your PAN Number*",
                  style: AppTextStyle.labelMedium(context),
                ),
                if (isPanVerified)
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
              controller: widget.panController,
              hintText: "e.g., ABCDE1234F",
              maxLength: 10,
              enabled: !isPanVerified,
              keyboardType: TextInputType.text,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.done,
            ),
          ],
        ),
        Gap(350),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => CustomButton(
              title: isPanVerified ? "Continue" : "Verify",
              isLoading: profileController.isLoading.value,
              onTap: isPanVerified ? widget.onTapVerify : _handleVerifyPan,
            ),
          ),
        ),
      ],
    );
  }
}
