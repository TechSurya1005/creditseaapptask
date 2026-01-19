import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:creaditsea/app/widget/CustomButton.dart';
import 'package:creaditsea/app/widget/CustomTextField.dart';
import 'package:creaditsea/core/di/service_locator.dart';
import 'package:creaditsea/core/utils/utils.dart';
import 'package:creaditsea/features/profile/controller/profile_controller.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class PersonalDetails extends StatefulWidget {
  final String title;
  final VoidCallback onTapContinue;
  const PersonalDetails({
    super.key,
    required this.title,
    required this.onTapContinue,
  });

  @override
  State<PersonalDetails> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetails> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  String? selectedGender;
  DateTime? selectedDob;
  String? selectedMaritalStatus;

  late final ProfileController profileController;

  @override
  void initState() {
    super.initState();
    profileController = sl<ProfileController>();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final response = await profileController.getMe();
      if (response['success'] == true || response['status'] == 200) {
        final user = response['data'] ?? response['user'];
        if (user != null) {
          setState(() {
            if (user['firstName'] != null) {
              _firstNameController.text = user['firstName'];
            }
            if (user['lastName'] != null) {
              _lastNameController.text = user['lastName'];
            }
            if (user['gender'] != null) {
              selectedGender = user['gender'];
            }
            if (user['maritalStatus'] != null) {
              selectedMaritalStatus = user['maritalStatus'];
            }
            if (user['dob'] != null) {
              try {
                // Handling potential different date formats from MongoDB ($date or raw string)
                String? dobStr;
                if (user['dob'] is Map) {
                  // Accessing the literal "$date" key
                  dobStr = user['dob'];
                } else if (user['dob'] is String) {
                  dobStr = user['dob'];
                }

                if (dobStr != null) {
                  selectedDob = DateTime.parse(dobStr);
                }
              } catch (e) {
                debugPrint("Error parsing DOB: $e");
              }
            }
          });
        }
      }
    } catch (e) {
      debugPrint("Error fetching user data: $e");
    }
  }

  DateTime tempSelectedDate = DateTime.now();

  Future<void> openCustomDatePicker(BuildContext context) async {
    const int minAge = 18;
    const int maxAge = 75;

    final DateTime now = DateTime.now();

    final DateTime lastAllowedDate = DateTime(
      now.year - minAge,
      now.month,
      now.day,
    );

    final DateTime firstAllowedDate = DateTime(
      now.year - maxAge,
      now.month,
      now.day,
    );

    /// ✅ SAFE initialization
    tempSelectedDate = selectedDob ?? lastAllowedDate;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: const Color(0xFFEFF6FF),
              child: SizedBox(
                width: 340,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// HEADER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.chevron_left),
                            onPressed: () {
                              final prevMonth = DateTime(
                                tempSelectedDate.year,
                                tempSelectedDate.month - 1,
                              );
                              if (!prevMonth.isBefore(firstAllowedDate)) {
                                setDialogState(
                                  () => tempSelectedDate = prevMonth,
                                );
                              }
                            },
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                "${_monthName(tempSelectedDate.month)} ${tempSelectedDate.year}",
                                style: AppTextStyle.titleMedium(context),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.chevron_right),
                            onPressed: () {
                              final nextMonth = DateTime(
                                tempSelectedDate.year,
                                tempSelectedDate.month + 1,
                              );
                              if (!nextMonth.isAfter(lastAllowedDate)) {
                                setDialogState(
                                  () => tempSelectedDate = nextMonth,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    /// CALENDAR
                    CalendarDatePicker(
                      initialDate: tempSelectedDate,
                      firstDate: firstAllowedDate,
                      lastDate: lastAllowedDate,
                      onDateChanged: (date) {
                        setDialogState(() => tempSelectedDate = date);
                      },
                    ),

                    /// FOOTER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              setState(() {
                                selectedDob = null;
                              });
                              Navigator.pop(context);
                            },
                            child: const Text("Clear"),
                          ),
                          Row(
                            children: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedDob = tempSelectedDate;
                                  });
                                  Navigator.pop(context);
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _monthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return months[month - 1];
  }

  Future<void> _handleUpdateProfile() async {
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        selectedGender == null ||
        selectedDob == null ||
        selectedMaritalStatus == null) {
      showAppDialog(
        context,
        title: 'Warning',
        subtitle: 'Please fill all mandatory fields.',
        dialogType: DialogType.warning,
      );
      return;
    }

    try {
      final dobStr =
          "${selectedDob!.year}-${selectedDob!.month.toString().padLeft(2, '0')}-${selectedDob!.day.toString().padLeft(2, '0')}";

      final response = await profileController.updateProfile(
        firstName: firstName,
        lastName: lastName,
        gender: selectedGender!,
        dob: dobStr,
        maritalStatus: selectedMaritalStatus!,
      );

      if (response['status'] == 200 || response['success'] == true) {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Success',
            subtitle: 'Profile updated successfully',
            dialogType: DialogType.success,
            onOk: widget.onTapContinue,
          );
        }
      } else {
        if (mounted) {
          showAppDialog(
            context,
            title: 'Error',
            subtitle: response['message'] ?? 'Update failed',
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
              onTap: () {
                exit(0);
              },
              child: Icon(Icons.arrow_back, size: AppSizes.iconLg),
            ),
            Gap(AppSpacing.spaceXl),
            Text(widget.title, style: AppTextStyle.titleLarge(context)),
            const Spacer(),
          ],
        ),
        Gap(AppSpacing.spaceLg),

        /// Example field
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("First Name*", style: AppTextStyle.labelMedium(context)),
                  Gap(AppSpacing.spaceSm),
                  CustomTextField(
                    controller: _firstNameController,
                    hintText: "Your First Name",
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
            ),
            Gap(AppSpacing.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Last Name*", style: AppTextStyle.labelMedium(context)),
                  Gap(AppSpacing.spaceSm),
                  CustomTextField(
                    controller: _lastNameController,
                    hintText: "Your Last Name",
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
            ),
          ],
        ),
        Gap(AppSpacing.spaceLg),
        Text("Gender*", style: AppTextStyle.labelMedium(context)),
        Gap(AppSpacing.spaceSm),
        Container(
          decoration: AppDecorations.commonCardDecoration(),
          alignment: Alignment.center,
          child: DropdownSearch<String>(
            items: (String filter, LoadProps? loadProps) {
              return ['Male', 'Female', 'Other'];
            },
            selectedItem: selectedGender,
            popupProps: const PopupProps.menu(
              showSearchBox: false,
              fit: FlexFit.loose,
            ),
            decoratorProps: DropDownDecoratorProps(
              decoration: InputDecoration(
                hintText: "Select Your Gender",
                isDense: true,
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.border,
                    width: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(AppSizes.cardRadiusMd),
                ),
                focusedBorder: InputBorder.none,
              ),
            ),
            onChanged: (String? value) {
              setState(() {
                selectedGender = value;
              });
            },
          ),
        ),
        Gap(AppSpacing.spaceLg),
        Text("Date of Birth*", style: AppTextStyle.labelMedium(context)),
        Gap(AppSpacing.spaceSm),
        InkWell(
          onTap: () => openCustomDatePicker(context),
          child: Container(
            decoration: AppDecorations.commonCardDecoration(),
            padding: EdgeInsets.all(AppSpacing.spaceMd),
            child: Row(
              children: [
                Text(
                  selectedDob == null
                      ? "DD - MM - YYYY"
                      : "${selectedDob!.day.toString().padLeft(2, '0')} - "
                            "${selectedDob!.month.toString().padLeft(2, '0')} - "
                            "${selectedDob!.year}",
                  style: AppTextStyle.labelMedium(context).copyWith(
                    color: selectedDob == null
                        ? AppColors.hintColor
                        : AppColors.text,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.calendar_month_outlined),
              ],
            ),
          ),
        ),
        Gap(AppSpacing.spaceLg),
        Text("Your Marital Status*", style: AppTextStyle.labelMedium(context)),
        Gap(AppSpacing.spaceSm),
        Container(
          decoration: AppDecorations.commonCardDecoration(),
          alignment: Alignment.center,
          child: DropdownSearch<String>(
            items: (String filter, LoadProps? loadProps) {
              return ['Married', 'UnMarried'];
            },
            selectedItem: selectedMaritalStatus,
            popupProps: const PopupProps.menu(
              showSearchBox: false,
              fit: FlexFit.loose,
            ),
            decoratorProps: DropDownDecoratorProps(
              decoration: InputDecoration(
                hintText: "Select",
                isDense: true,
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.border,
                    width: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(AppSizes.cardRadiusMd),
                ),
                focusedBorder: InputBorder.none,
              ),
            ),
            onChanged: (String? value) {
              setState(() {
                selectedMaritalStatus = value;
              });
            },
          ),
        ),
        Gap(250),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => CustomButton(
              title: "Continue",
              isLoading: profileController.isLoading.value,
              onTap: _handleUpdateProfile,
            ),
          ),
        ),
      ],
    );
  }
}
