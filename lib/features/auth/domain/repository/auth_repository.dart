import 'package:creaditsea/features/auth/domain/services/auth_service.dart';

abstract class AuthRepository {
  Future<Map<String, dynamic>> sendOTP(String mobile);
  Future<Map<String, dynamic>> verifyOTP(String mobile, String otp);
  Future<Map<String, dynamic>> setPassword(
    String mobile,
    String password,
    String confirmPassword,
  );
  Future<Map<String, dynamic>> login(String mobile, String password);
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<Map<String, dynamic>> sendOTP(String mobile) async {
    return await _authService.sendOTP(mobile);
  }

  @override
  Future<Map<String, dynamic>> verifyOTP(String mobile, String otp) async {
    return await _authService.verifyOTP(mobile, otp);
  }

  @override
  Future<Map<String, dynamic>> setPassword(
    String mobile,
    String password,
    String confirmPassword,
  ) async {
    return await _authService.setPassword(mobile, password, confirmPassword);
  }

  @override
  Future<Map<String, dynamic>> login(String mobile, String password) async {
    return await _authService.login(mobile, password);
  }
}
