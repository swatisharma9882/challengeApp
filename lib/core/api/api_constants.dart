class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://192.168.1.21:5000/api/v1/';

  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static const String signup = "user/signup";
  static const String signIn = "user/login";
  static const String verifyOtp = "user/verify-otp";
  static const String resendOtp = "user/resend-otp";
  static const String addQuestions = "user/add-questions";
  static const String verifyForgetPassword = "user/verify-forget-password";
  static const String setResetPassword = "user/set-reset-password";

}