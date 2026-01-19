import 'package:creaditsea/core/network/AppUrl.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/features/auth/domain/services/auth_service.dart';

class AuthServiceImpl implements AuthService {
  final DioClient _dioClient;

  AuthServiceImpl(this._dioClient);

  @override
  Future<Map<String, dynamic>> sendOTP(String mobile) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        false,
        AppUrl.authEndPoints.sendOTP,
        {'mobile': mobile},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> verifyOTP(String mobile, String otp) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        false,
        AppUrl.authEndPoints.verifyOTP,
        {'mobile': mobile, 'otp': otp},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> setPassword(
    String mobile,
    String password,
    String confirmPassword,
  ) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        false,
        AppUrl.authEndPoints.setPassword,
        {
          'mobile': mobile,
          'password': password,
          'confirmPassword': confirmPassword,
        },
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> login(String mobile, String password) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        false,
        AppUrl.authEndPoints.signIn,
        {'mobile': mobile, 'password': password},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
