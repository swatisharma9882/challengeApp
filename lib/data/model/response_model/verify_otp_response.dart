class VerifyOtpResponse {
  final int statusCode;
  final bool status;
  final String message;
  final VerifyOtpData? data;

  VerifyOtpResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] != null && (json['data'] as Map).isNotEmpty)
          ? VerifyOtpData.fromJson(json['data'])
          : null,
    );
  }
}
class VerifyOtpData {
  final String userId;
  final String email;
  final String token;

  VerifyOtpData({
    required this.userId,
    required this.email,
    required this.token,
  });

  factory VerifyOtpData.fromJson(Map<String, dynamic> json) {
    return VerifyOtpData(
      userId: json['userId'],
      email: json['email'],
      token: json['token']??json['accessToken'],
    );
  }
}
