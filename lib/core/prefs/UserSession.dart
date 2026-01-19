import 'package:creaditsea/app/constants/AppKeys.dart';
import 'package:creaditsea/core/prefs/PrefsHelper.dart';

class UserSession {
  static Future<void> saveUserSession({
    required String token,
    required Map<String, dynamic> user,
  }) async {
    await PrefsHelper.setBool(AppKeys.isLoggedIn, true);
    await PrefsHelper.setString(AppKeys.userLoginToken, token);

    if (user['_id'] != null) {
      await PrefsHelper.setString(AppKeys.userId, user['_id']);
    }
    if (user['mobile'] != null) {
      await PrefsHelper.setString(AppKeys.userPhone, user['mobile']);
    }
    if (user['isMobileVerified'] != null) {
      await PrefsHelper.setBool(
        AppKeys.userIsPhoneVerified,
        user['isMobileVerified'],
      );
    }
    if (user['emailVerified'] != null) {
      await PrefsHelper.setBool(
        AppKeys.userIsEmailVerified,
        user['emailVerified'],
      );
    }
    if (user['panVerified'] != null) {
      await PrefsHelper.setBool(AppKeys.userKycVerified, user['panVerified']);
    }
    // Add more fields as per response if needed
  }

  static Future<void> logout() async {
    await PrefsHelper.clear();
  }

  static Future<bool> isLoggedIn() async {
    return await PrefsHelper.getBool(AppKeys.isLoggedIn) ?? false;
  }
}
