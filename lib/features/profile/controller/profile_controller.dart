import 'package:creaditsea/features/profile/domain/repository/profile_repository.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final ProfileRepository _profileRepository;

  ProfileController(this._profileRepository);

  RxBool isLoading = false.obs;

  Future<Map<String, dynamic>> updateProfile({
    required String firstName,
    required String lastName,
    required String gender,
    required String dob,
    required String maritalStatus,
  }) async {
    isLoading.value = true;
    try {
      final data = {
        'firstName': firstName,
        'lastName': lastName,
        'gender': gender,
        'dob': dob,
        'maritalStatus': maritalStatus,
      };
      final response = await _profileRepository.updateProfile(data);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> sendEmailOTP(String email) async {
    isLoading.value = true;
    try {
      final response = await _profileRepository.sendEmailOTP(email);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyEmailOTP(String email, String otp) async {
    isLoading.value = true;
    try {
      final response = await _profileRepository.verifyEmailOTP(email, otp);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyPan(String panNumber) async {
    isLoading.value = true;
    try {
      final response = await _profileRepository.verifyPan(panNumber);
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getMe() async {
    isLoading.value = true;
    try {
      final response = await _profileRepository.getMe();
      isLoading.value = false;
      return response;
    } catch (e) {
      isLoading.value = false;
      rethrow;
    }
  }
}
