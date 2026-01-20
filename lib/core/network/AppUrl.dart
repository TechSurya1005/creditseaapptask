abstract class AppUrl {
  static const String baseUrlProd =
      "https://creditseataskbackend.onrender.com/api"; // Production
  static const String baseUrlDev =
      "https://creditseataskbackend.onrender.com/api"; // Development
  static AppUrlEndpoints get authEndPoints => _AuthEndPoints();
}

abstract class AppUrlEndpoints {
  String get sendOTP;
  String get verifyOTP;
  String get setPassword;
  String get signIn;
  String get sendOTPMail;
  String get verifyMailOTP;
  String get verifyPan;
  String get getMeUser;
  String get updateProfile;
  String get applyLoan;
  String get getLoanData;
  String get acceptLoan;
}

class _AuthEndPoints implements AppUrlEndpoints {
  @override
  String get setPassword => "/auth/set-password";

  @override
  String get sendOTP => "/auth/send-mobile-otp";

  @override
  String get signIn => "/auth/login";

  @override
  String get verifyOTP => "/auth/verify-mobile-otp";

  @override
  String get sendOTPMail => "/users/send-email-otp";

  @override
  String get verifyMailOTP => "/users/verify-email-otp";

  @override
  String get verifyPan => "/users/verify-pan";

  @override
  String get getMeUser => "/users/me";

  @override
  String get updateProfile => "/users/update-profile";

  @override
  String get applyLoan => "/users/apply-loan";

  @override
  String get getLoanData => '/users/loan-status';

  @override
  String get acceptLoan => '/users/accept-offer';
}
