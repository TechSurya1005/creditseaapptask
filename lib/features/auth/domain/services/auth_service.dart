import 'package:creaditsea/core/network/AppUrl.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:flutter/foundation.dart';

abstract class AuthService {
  Future<Map<String, dynamic>> sendOTP(String mobile);
  Future<Map<String, dynamic>> verifyOTP(String mobile, String otp);
  Future<Map<String, dynamic>> setPassword(
    String mobile,
    String password,
    String confirmPassword,
  );
  Future<Map<String, dynamic>> login(String mobile, String password);
}

class AuthServiceImpl implements AuthService {
  final DioClient _dioClient;

  AuthServiceImpl(this._dioClient);

  @override
  Future<Map<String, dynamic>> sendOTP(String mobile) async {
    final String url =
        "${_dioClient.dio?.options.baseUrl}${AppUrl.authEndPoints.sendOTP}";
    if (kDebugMode) {
      print("Sending Request OTP to: $url");
    }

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
