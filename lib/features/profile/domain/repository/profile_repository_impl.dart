import 'package:creaditsea/features/profile/domain/repository/profile_repository.dart';
import 'package:creaditsea/features/profile/domain/services/profile_service.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileService _profileService;

  ProfileRepositoryImpl(this._profileService);

  @override
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data) async {
    return await _profileService.updateProfile(data);
  }

  @override
  Future<Map<String, dynamic>> sendEmailOTP(String email) async {
    return await _profileService.sendEmailOTP(email);
  }

  @override
  Future<Map<String, dynamic>> verifyEmailOTP(String email, String otp) async {
    return await _profileService.verifyEmailOTP(email, otp);
  }

  @override
  Future<Map<String, dynamic>> verifyPan(String panNumber) async {
    return await _profileService.verifyPan(panNumber);
  }

  @override
  Future<Map<String, dynamic>> getMe() async {
    return await _profileService.getMe();
  }
}
