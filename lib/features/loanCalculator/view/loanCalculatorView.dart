import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/routes/AppRoutes.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/loanCalculator/controller/LoanCalulatorController.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' hide Response;
import 'package:dropdown_search/dropdown_search.dart';
import 'package:gap/gap.dart';
import 'package:creaditsea/app/constants/AppImages.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/DashedContainer.dart';
import 'package:creaditsea/features/loanCalculator/widget/LoanAmountSlider.dart';
import 'package:go_router/go_router.dart';

class LoanCalculatorView extends StatefulWidget {
  const LoanCalculatorView({super.key});

  @override
  State<LoanCalculatorView> createState() => _LoanCalculatorViewState();
}

class _LoanCalculatorViewState extends State<LoanCalculatorView> {
  late final LoanCalculatorController controller;

  @override
  void initState() {
    super.initState();
    controller = sl<LoanCalculatorController>();
  }

  Future<void> _handleApplyLoan() async {
    try {
      final response = await controller.applyLoan();
      if (response['success'] == true || response['status'] == 200) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle:
                response['message'] ??
                'Loan application submitted successfully.',
            dialogType: DialogType.success,
            onOk: () {
              context.goNamed(AppRouteNames.profile, extra: "loanCalculator");
            },
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'Failed to apply for loan.',
            dialogType: DialogType.error,
          );
        }
      }
    } catch (e) {
      String errorMessage = "An error occurred. Please try again.";
      if (e is DioException) {
        if (e.response != null && e.response?.data != null) {
          if (e.response?.data is Map) {
            errorMessage = e.response?.data['message'] ?? errorMessage;
          }
        }
      }
      if (mounted) {
        showAppDialog(
          context,
          title: 'Error',
          subtitle: errorMessage,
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
        showAppDialog(
          context,
          title: 'Warning',
          subtitle:
              'Are you sure you want to go back? Your progress will be lost.',
          dialogType: DialogType.warning,
          showCancel: true,
          okButtonText: 'Yes',
          onOk: () {
            context.pop();
          },
        );
      },
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          body: Column(
            children: [
              Gap(AppSpacing.spaceXxxxxxl),
              Image.asset(AppImages.appFullColoredLogo),
              Gap(AppSpacing.spaceXl),
              Expanded(
                child: Container(
                  decoration: AppDecorations.topRoundedContainer(
                    radius: AppSizes.cardRadiusXxl,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.grey.shade500,
                        offset: const Offset(-2, 0),
                      ),
                    ],
                  ),
                  child: ListView(
                    padding: EdgeInsets.all(AppSpacing.spaceLg),
                    children: [
                      Gap(AppSpacing.spaceMd),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              showAppDialog(
                                context,
                                title: 'Warning',
                                subtitle:
                                    'Are you sure you want to go back? Your progress will be lost.',
                                dialogType: DialogType.warning,
                                showCancel: true,
                                okButtonText: 'Yes',
                                onOk: () {
                                  context.pop();
                                },
                              );
                            },
                            child: Icon(
                              Icons.arrow_back,
                              size: AppSizes.iconLg,
                            ),
                          ),
                          Gap(AppSpacing.spaceXl),
                          Text(
                            "Apply For Loan",
                            style: AppTextStyle.titleLarge(context),
                          ),
                          const Spacer(),
                        ],
                      ),
                      Gap(AppSpacing.spaceSm),
                      Text(
                        "We've calculated your loan eligibility. Select your preferred loan amount and tenure.",
                        style: AppTextStyle.labelSmall(context),
                      ),
                      Gap(AppSpacing.spaceMd),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DashedContainer(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.spaceMd),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Interest Per Day 1%",
                                style: AppTextStyle.labelMedium(context),
                              ),
                            ),
                          ),
                          DashedContainer(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.spaceMd),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Processing Fee  10%",
                                style: AppTextStyle.labelMedium(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(color: AppColors.border),
                      Gap(AppSpacing.spaceSm),
                      Text(
                        "Purpose of Loan*",
                        style: AppTextStyle.labelMedium(context),
                      ),
                      Gap(AppSpacing.spaceMd),
                      Obx(
                        () => Container(
                          decoration: AppDecorations.commonCardDecoration(
                            borderRadius: 0,
                          ),
                          alignment: Alignment.center,
                          child: DropdownSearch<String>(
                            items: (filter, loadProps) => [
                              'Debt Consolidation',
                              'Medical Emergency',
                              'Asset Purchase (Vehicle / Equipment)',
                              'Home Renovation',
                            ],
                            selectedItem:
                                controller.selectedPurpose.value.isEmpty
                                ? null
                                : controller.selectedPurpose.value,
                            popupProps: const PopupProps.menu(
                              showSearchBox: false,
                              fit: FlexFit.loose,
                            ),
                            decoratorProps: DropDownDecoratorProps(
                              decoration: InputDecoration(
                                hintText: "Select purpose of loan",
                                isDense: true,
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: AppColors.border,
                                    width: 0.6,
                                  ),
                                ),
                                focusedBorder: InputBorder.none,
                              ),
                            ),
                            onChanged: controller.updatePurpose,
                          ),
                        ),
                      ),
                      Gap(AppSpacing.spaceMd),
                      Row(
                        children: [
                          Text(
                            "Principal Amount*",
                            style: AppTextStyle.labelMedium(context),
                          ),
                          Gap(AppSpacing.spaceXxxxxxxxxl),
                          Expanded(
                            child: TextField(
                              controller: controller.principalController,
                              style: AppTextStyle.labelMedium(context),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: controller.updatePrincipal,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 5,
                                ),
                                hintText: "30,000",
                                border: InputBorder.none,
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    8.0,
                                    12.0,
                                    0,
                                    11.0,
                                  ),
                                  child: Image.asset(
                                    "assets/image/rupee.png",
                                    height: 16,
                                    width: 16,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.errorColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(AppSpacing.spaceMd),
                      Obx(
                        () => LoanAmountSlider(
                          min: controller.minLoan,
                          max: controller.maxLoan,
                          value: controller.loanAmount.value,
                          onChanged: controller.updateLoanAmount,
                        ),
                      ),
                      Gap(AppSpacing.spaceLg),
                      Row(
                        children: [
                          Text(
                            "Tenure*",
                            style: AppTextStyle.labelMedium(context),
                          ),
                          const Spacer(),
                          Expanded(
                            child: TextField(
                              controller: controller.tenureController,
                              style: AppTextStyle.labelMedium(context),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: controller.updateTenureFromText,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 5,
                                ),
                                hintText: "40 Days",
                                suffixText: "Days",
                                suffixStyle: AppTextStyle.labelSmall(context),
                                border: InputBorder.none,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.cardElevationMd,
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.errorColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(AppSpacing.spaceMd),
                      Obx(
                        () => LoanAmountSlider(
                          min: controller.minTenureValue,
                          max: controller.maxTenureValue,
                          value: controller.tenureDays.value,
                          onChanged: controller.updateTenure,
                        ),
                      ),
                      Gap(AppSpacing.spaceLg),
                      // Summary Card
                      Obx(
                        () => Container(
                          padding: EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade400,
                                Colors.cyan.shade300,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppSizes.cardRadiusSm,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.shade200,
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Container(
                            padding: EdgeInsets.all(AppSpacing.spaceLg),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppSizes.cardRadiusSm,
                              ),
                              color: Colors.white,
                            ),
                            child: Column(
                              children: [
                                _buildSummaryRow(
                                  context,
                                  "Principal Amount",
                                  controller.formatCurrency(
                                    controller.loanAmount.value,
                                  ),
                                ),
                                Gap(AppSpacing.spaceSm),
                                _buildSummaryRow(
                                  context,
                                  "Interest (${controller.tenureDays.value.toInt()} days @ 1%)",
                                  controller.formatCurrency(
                                    controller.totalInterest,
                                  ),
                                ),
                                Gap(AppSpacing.spaceSm),
                                _buildSummaryRow(
                                  context,
                                  "Processing Fee (10%)",
                                  controller.formatCurrency(
                                    controller.processingFee,
                                  ),
                                ),
                                Divider(
                                  color: AppColors.border,
                                  thickness: 1,
                                  height: AppSpacing.spaceLg,
                                ),
                                _buildSummaryRow(
                                  context,
                                  "Total Payable",
                                  controller.formatCurrency(
                                    controller.totalPayable,
                                  ),
                                  isTotal: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Gap(AppSpacing.spaceLg),
                      ShaderMask(
                        shaderCallback: (bounds) =>
                            LinearGradient(
                              colors: [
                                Colors.blue.shade400,
                                Colors.cyan.shade300,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(
                              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                            ),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Thank you for choosing CreditSea. Please accept to proceed with the loan details.",
                          style: AppTextStyle.labelMedium(
                            context,
                          ).copyWith(color: AppColors.textDark),
                        ),
                      ),
                      Gap(AppSpacing.spaceXl),
                      // Apply Button
                      Obx(
                        () => CustomButton(
                          title: "Apply",
                          isLoading: controller.isLoading.value,
                          onTap: _handleApplyLoan,
                        ),
                      ),
                      Gap(AppSpacing.spaceLg),
                      InkWell(
                        onTap: () {
                          showAppDialog(
                            context,
                            title: 'Exit',
                            subtitle: 'Are you sure you want to exit?',
                            dialogType: DialogType.warning,
                            showCancel: true,
                            okButtonText: 'Yes',
                            onOk: () {
                              exit(0);
                            },
                          );
                        },
                        child: Container(
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 2,
                              color: AppColors.primaryLight,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.cardBackground,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "Cancel",
                            style: AppTextStyle.labelMedium(context).copyWith(
                              color: AppColors.text,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyle.labelMedium(context).copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: AppTextStyle.titleMedium(context).copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryLight,
            fontSize: isTotal ? 20 : 16,
          ),
        ),
      ],
    );
  }
}
