class AddAnswerResponse {
  final int statusCode;
  final bool status;
  final String message;
  final AddAnswerData? data;

  AddAnswerResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory AddAnswerResponse.fromJson(Map<String, dynamic> json) {
    return AddAnswerResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? AddAnswerData.fromJson(json['data']) : null,
    );
  }
}

class AddAnswerData {
  final String id;
  final String email;
  final bool isBlocked;
  final bool isDeleted;
  final bool isEmailVerified;
  final bool isOtpVerified;
  final bool isQuestionsCompleted;
  final String name;
  final String? otp;
  final String? otpExpiresAt;
  final String password;
  final String type;
  final String updatedAt;
  final String accessToken;
  final String accomplish;
  final String goal;
  final String commit;

  AddAnswerData({
    required this.id,
    required this.email,
    required this.isBlocked,
    required this.isDeleted,
    required this.isEmailVerified,
    required this.isOtpVerified,
    required this.isQuestionsCompleted,
    required this.name,
    this.otp,
    this.otpExpiresAt,
    required this.password,
    required this.type,
    required this.updatedAt,
    required this.accessToken,
    required this.accomplish,
    required this.goal,
    required this.commit,
  });

  factory AddAnswerData.fromJson(Map<String, dynamic> json) {
    return AddAnswerData(
      id: json['_id'],
      email: json['email'],
      isBlocked: json['isBlocked'],
      isDeleted: json['isDeleted'],
      isEmailVerified: json['isEmailVerified'],
      isOtpVerified: json['isOtpVerified'],
      isQuestionsCompleted: json['isQuestionsCompleted'],
      name: json['name'],
      otp: json['otp'],
      otpExpiresAt: json['otpExpiresAt'],
      password: json['password'],
      type: json['type'],
      updatedAt: json['updatedAt'],
      accessToken: json['accessToken'],
      accomplish: json['accomplish'],
      goal: json['goal'],
      commit: json['commit'],
    );
  }
}
