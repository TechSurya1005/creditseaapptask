abstract class ProfileRepository {
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data);
  Future<Map<String, dynamic>> sendEmailOTP(String email);
  Future<Map<String, dynamic>> verifyEmailOTP(String email, String otp);
  Future<Map<String, dynamic>> verifyPan(String panNumber);
  Future<Map<String, dynamic>> getMe();
}
