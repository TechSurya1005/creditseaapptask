import 'package:creaditsea/features/loanCalculator/domain/repository/loan_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoanCalculatorController extends GetxController {
  final LoanRepository _loanRepository;

  // Loan amount - this will be used by BOTH slider and text field
  var loanAmount = 35000.0.obs;

  // Tenure (in days)
  var tenureDays = 40.0.obs;

  // Selected purpose
  var selectedPurpose = RxString('');

  // Loading state
  RxBool isLoading = false.obs;

  // Loan Status Data
  var loanData = Rxn<Map<String, dynamic>>();

  // TextEditingControllers
  late TextEditingController principalController;
  late TextEditingController tenureController;

  // Constants
  static const double minLoanAmount = 5000.0;
  static const double maxLoanAmount = 80000.0;
  static const double minTenure = 7.0;
  static const double maxTenure = 90.0;
  static const double interestRatePerDay = 0.01; // 1%
  static const double processingFeeRate = 0.10; // 10%

  double get minLoan => minLoanAmount;
  double get maxLoan => maxLoanAmount;
  double get minTenureValue => minTenure;
  double get maxTenureValue => maxTenure;

  // Computed values
  double get totalInterest =>
      loanAmount.value * interestRatePerDay * tenureDays.value;
  double get processingFee => loanAmount.value * processingFeeRate;
  double get totalPayable => loanAmount.value + totalInterest + processingFee;

  LoanCalculatorController(this._loanRepository) {
    _initControllers();
    _setupListeners();
  }

  void _initControllers() {
    principalController = TextEditingController(
      text: loanAmount.value.toInt().toString(),
    );

    tenureController = TextEditingController(
      text: tenureDays.value.toInt().toString(),
    );
  }

  void _setupListeners() {
    // When loanAmount changes (from slider), update the text field
    ever(loanAmount, (value) {
      final newText = value.toInt().toString();
      if (principalController.text != newText) {
        principalController.text = newText;
        principalController.selection = TextSelection.fromPosition(
          TextPosition(offset: principalController.text.length),
        );
      }
    });

    // When tenureDays changes (from slider), update the text field
    ever(tenureDays, (value) {
      final newText = value.toInt().toString();
      if (tenureController.text != newText) {
        tenureController.text = newText;
        tenureController.selection = TextSelection.fromPosition(
          TextPosition(offset: tenureController.text.length),
        );
      }
    });
  }

  @override
  void onClose() {
    principalController.dispose();
    tenureController.dispose();
    super.onClose();
  }

  // Update slider value
  void updateLoanAmount(double value) {
    if (value > maxLoanAmount) {
      loanAmount.value = maxLoanAmount;
      Get.snackbar(
        'Maximum Limit Reached',
        'Maximum loan amount is ₹${maxLoanAmount.toInt()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } else if (value < minLoanAmount) {
      loanAmount.value = minLoanAmount;
    } else {
      loanAmount.value = value;
    }
  }

  // Update tenure from slider
  void updateTenure(double value) {
    if (value > maxTenure) {
      tenureDays.value = maxTenure;
    } else if (value < minTenure) {
      tenureDays.value = minTenure;
    } else {
      tenureDays.value = value;
    }
  }

  // Update selected purpose
  void updatePurpose(String? value) {
    if (value != null) {
      selectedPurpose.value = value;
    }
  }

  // Update from principal text field input
  void updatePrincipal(String value) {
    if (value.isEmpty) {
      loanAmount.value = minLoanAmount;
      return;
    }

    final amount = double.tryParse(value);
    if (amount != null) {
      if (amount > maxLoanAmount) {
        loanAmount.value = maxLoanAmount;
        Get.snackbar(
          'Maximum Limit Reached',
          'Maximum loan amount is ₹${maxLoanAmount.toInt()}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      } else if (amount < minLoanAmount) {
        loanAmount.value = minLoanAmount;
      } else {
        loanAmount.value = amount;
      }
    }
  }

  // Update from tenure text field input
  void updateTenureFromText(String value) {
    if (value.isEmpty) {
      tenureDays.value = minTenure;
      return;
    }

    final days = double.tryParse(value);
    if (days != null) {
      if (days > maxTenure) {
        tenureDays.value = maxTenure;
      } else if (days < minTenure) {
        tenureDays.value = minTenure;
      } else {
        tenureDays.value = days;
      }
    }
  }

  // Format currency
  String formatCurrency(double amount) {
    return '₹${amount.toStringAsFixed(0)}';
  }

  Future<Map<String, dynamic>> applyLoan() async {
    if (selectedPurpose.value.isEmpty) {
      return {
        'success': false,
        'message': 'Please select the purpose of your loan.',
      };
    }

    isLoading.value = true;
    try {
      final data = {
        'principalAmount': loanAmount.value.toInt(),
        'tenureDays': tenureDays.value.toInt(),
        'purpose': selectedPurpose.value,
      };
      final response = await _loanRepository.applyLoan(data);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getLoanStatus() async {
    isLoading.value = true;
    try {
      final response = await _loanRepository.getLoanStatus();
      if (response['success'] == true) {
        loanData.value = response['data'];
      }
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> acceptOffer(String loanId) async {
    isLoading.value = true;
    try {
      final response = await _loanRepository.acceptOffer(loanId);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }
}
