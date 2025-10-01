class SignupResponse {
  final int statusCode;
  final bool status;
  final String message;
  final SignupData? data;

  SignupResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? "",
      data: json['data'] != null ? SignupData.fromJson(json['data']) : null,
    );
  }
}


class SignupData {
  final String? id;
  final String? email;
  final String? type;
  final String? name;

  // GOOGLE specific
  final String? accessToken;
  final bool? isBlocked;
  final bool? isDeleted;
  final bool? isEmailVerified;
  final bool? isOtpVerified;
  final bool? isQuestionsCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // MANUAL specific
  final String? otp;

  SignupData({
    this.id,
    this.email,
    this.type,
    this.name,
    this.accessToken,
    this.isBlocked,
    this.isDeleted,
    this.isEmailVerified,
    this.isOtpVerified,
    this.isQuestionsCompleted,
    this.createdAt,
    this.updatedAt,
    this.otp,
  });

  factory SignupData.fromJson(Map<String, dynamic> json) {
    return SignupData(
      id: json['_id'] ?? json['userId'],
      email: json['email'],
      type: json['type'],
      name: json['name'],
      accessToken: json['accessToken'],
      isBlocked: json['isBlocked'],
      isDeleted: json['isDeleted'],
      isEmailVerified: json['isEmailVerified'],
      isOtpVerified: json['isOtpVerified'],
      isQuestionsCompleted: json['isQuestionsCompleted'],
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      otp: json['OTP'],
    );
  }
}
