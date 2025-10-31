class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://192.168.1.28:5000/api/v1/';
  // static const String baseUrl = 'http://mobileappindia.com:5002/api/v1/';

  static const Map<String, String> defaultHeaders = {'Content-Type': 'application/json', 'Accept': 'application/json'};

  static const String clientId = "444832949089-f0shnb70ju54phlor6bnq0pihq89gpes.apps.googleusercontent.com";

  //Auth
  static const String signup = "user/signup";
  static const String signIn = "user/login";
  static const String verifyOtp = "user/verify-otp";
  static const String resendOtp = "user/resend-otp";
  static const String addQuestions = "user/add-questions";
  static const String verifyForgetPassword = "user/verify-forget-password";
  static const String setResetPassword = "user/set-reset-password";
  static const String logout = "user/logout";

  //Create Pot
  static const String getPotCategories = "admin/get-challenges";
  static const String createChallenge = "user/create-challenge";
  static const String getActivePots = "user/get-active-pots";
  static const String getAvailablePots = "user/get-available-pots";
  static const String getCompletedPots = "user/get-completed-pots";
  static const String getChallenge = "user/get-challenge";
  static const String getCommunity = "user/get-community";
  static const String getPotDetails = "user/get-pot-details";

  ///Daily Check In
  static const String dailyCheckIn = "user/daily-check-in";

  ///Join Pot
 static const String joinFreePot="user/free-challenge-accept";

 ///Pending pot
 static const String pendingPot ="user/get-pot-updates";
}
