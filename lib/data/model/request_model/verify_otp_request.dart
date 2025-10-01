class VerifyOtpRequest {
  final String email;
  final int otp;

  VerifyOtpRequest({
    required this.email,
    required this.otp,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "otp": otp,
  };
}
