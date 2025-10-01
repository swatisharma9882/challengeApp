class ResendOtpResponse {
  final int statusCode;
  final bool status;
  final String message;
  final ResendOtpData? data;

  ResendOtpResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory ResendOtpResponse.fromJson(Map<String, dynamic> json) {
    return ResendOtpResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] != null && (json['data'] as Map).isNotEmpty)
          ? ResendOtpData.fromJson(json['data'])
          : null,
    );
  }
}

class ResendOtpData {
  final String userId;
  final String email;
  final String otp;

  ResendOtpData({
    required this.userId,
    required this.email,
    required this.otp,
  });

  factory ResendOtpData.fromJson(Map<String, dynamic> json) {
    return ResendOtpData(
      userId: json['userId'],
      email: json['email'],
      otp: json['otp'],
    );
  }
}
