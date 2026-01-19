import 'dart:async';
import 'package:creaditsea/core/prefs/UserSession.dart';
import 'package:creaditsea/features/auth/domain/repository/auth_repository.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  RxString mobileNumber = ''.obs;
  RxBool isLoading = false.obs;

  void setMobileNumber(String number) {
    mobileNumber.value = number;
  }

  RxString mobile = ''.obs;
  RxString pass = ''.obs;

  void setMobilePass(String number, String password) {
    mobile.value = number;
    pass.value = password;
  }

  RxString Otp = ''.obs;

  void setOTP(String otp) {
    Otp.value = otp;
  }

  final RxInt currentPage = 0.obs;
  final RxBool isVerify = false.obs;
  final RxString phoneNumber = ''.obs;

  static const int otpDuration = 30;

  RxInt secondsRemaining = otpDuration.obs;
  RxBool isOtpExpired = false.obs;
  Timer? _otpTimer;

  /// Start OTP Timer
  void startOtpTimer() {
    _otpTimer?.cancel();

    secondsRemaining.value = otpDuration;
    isOtpExpired.value = false;

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value == 0) {
        isOtpExpired.value = true;
        timer.cancel();
      } else {
        secondsRemaining.value--;
      }
    });
  }

  /// Stop Timer (on back / success)
  void stopOtpTimer() {
    _otpTimer?.cancel();
  }

  /// Format 00:30
  String get formattedOtpTime {
    final sec = secondsRemaining.value.toString().padLeft(2, '0');
    return "00:$sec";
  }

  @override
  void onClose() {
    stopOtpTimer();
    super.onClose();
  }

  RxString password = ''.obs;
  RxString confirmPassword = ''.obs;

  void setPassword(String value) => password.value = value;
  void setConfirmPassword(String value) => confirmPassword.value = value;

  Future<Map<String, dynamic>> sendOTP(String mobile) async {
    isLoading.value = true;
    try {
      final response = await _authRepository.sendOTP(mobile);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyOTP(String mobile, String otp) async {
    isLoading.value = true;
    try {
      final response = await _authRepository.verifyOTP(mobile, otp);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> setPasswordApi(
    String mobile,
    String password,
    String confirmPassword,
  ) async {
    isLoading.value = true;
    try {
      final response = await _authRepository.setPassword(
        mobile,
        password,
        confirmPassword,
      );
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> login(String mobile, String password) async {
    isLoading.value = true;
    try {
      final response = await _authRepository.login(mobile, password);

      if (response['success'] == true) {
        final String? token = response['token'];
        final Map<String, dynamic>? user = response['user'];

        if (token != null && user != null) {
          await UserSession.saveUserSession(token: token, user: user);
        }
      }

      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }
}
