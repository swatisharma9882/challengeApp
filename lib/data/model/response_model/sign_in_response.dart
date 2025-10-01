class SignInResponse {
  final int statusCode;
  final bool status;
  final String message;
  final LoginData? data;

  SignInResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    return SignInResponse(
      statusCode: json["statusCode"] ?? 0,
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      data: json["data"] != null ? LoginData.fromJson(json["data"]) : null,
    );
  }
}

class LoginData {
  final String id;
  final String email;
  final int v;
  final String createdAt;
  final bool isBlocked;
  final bool isDeleted;
  final bool isEmailVerified;
  final bool isOtpVerified;
  final bool isQuestionsCompleted;
  final String name;
  final String otp;
  final String otpExpiresAt;
  final String password;
  final String type;
  final String updatedAt;
  final String accessToken;

  LoginData({
    required this.id,
    required this.email,
    required this.v,
    required this.createdAt,
    required this.isBlocked,
    required this.isDeleted,
    required this.isEmailVerified,
    required this.isOtpVerified,
    required this.isQuestionsCompleted,
    required this.name,
    required this.otp,
    required this.otpExpiresAt,
    required this.password,
    required this.type,
    required this.updatedAt,
    required this.accessToken,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      id: json["_id"] ?? "",
      email: json["email"] ?? "",
      v: json["__v"] ?? 0,
      createdAt: json["createdAt"] ?? "",
      isBlocked: json["isBlocked"] ?? false,
      isDeleted: json["isDeleted"] ?? false,
      isEmailVerified: json["isEmailVerified"] ?? false,
      isOtpVerified: json["isOtpVerified"] ?? false,
      isQuestionsCompleted: json["isQuestionsCompleted"] ?? false,
      name: json["name"] ?? "",
      otp: json["otp"] ?? "",
      otpExpiresAt: json["otpExpiresAt"] ?? "",
      password: json["password"] ?? "",
      type: json["type"] ?? "",
      updatedAt: json["updatedAt"] ?? "",
      accessToken: json["accessToken"] ?? "",
    );
  }
}
