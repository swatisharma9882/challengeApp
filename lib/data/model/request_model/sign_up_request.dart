class SignupRequest {
  final String name;
  final String email;
  final String type;
  final String password;

  SignupRequest({
    required this.name,
    required this.email,
    required this.type,
   required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "type": type,
      "password": password,
    };
  }
}
