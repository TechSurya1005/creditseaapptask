import 'package:creaditsea/core/network/AppUrl.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/features/profile/domain/services/profile_service.dart';

class ProfileServiceImpl implements ProfileService {
  final DioClient _dioClient;

  ProfileServiceImpl(this._dioClient);

  @override
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.getPutApiResponse(
        true,
        AppUrl.authEndPoints.updateProfile,
        data,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> sendEmailOTP(String email) async {
    try {
      final response = await _dioClient.getGetApiResponse(
        AppUrl.authEndPoints.sendOTPMail,
        queryParameters: {'email': email},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> verifyEmailOTP(String email, String otp) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        true,
        AppUrl.authEndPoints.verifyMailOTP,
        {'email': email, 'otp': otp},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> verifyPan(String panNumber) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        true,
        AppUrl.authEndPoints.verifyPan,
        {'pan': panNumber},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> getMe() async {
    try {
      final response = await _dioClient.getGetApiResponse(
        AppUrl.authEndPoints.getMeUser,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
