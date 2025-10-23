mixin ValidationMixin {

  String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Full name is required';
    if (value.trim().length < 2) return 'Full name must be at least 2 characters';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Password is required';
    if (value.trim().length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirmPassword(String? value, String originalPassword) {
    if (value == null || value.trim().isEmpty) return 'Confirm password is required';
    if (value.trim() != originalPassword.trim()) return 'Passwords do not match';
    return null;
  }

  String? validateChallengeTitle(String? value) {
    if (value == null || value.trim().isEmpty) return 'Challenge title is required';
    if (value.trim().length < 2) return 'Challenge Title must be at least 2 characters';
    return null;
  }

  String? validateChallengeDescription(String? value) {
    if (value == null || value.trim().isEmpty) return 'Challenge description is required';
    if (value.trim().length < 2) return 'Challenge description must be at least 2 characters';
    return null;
  }

  String? validateChallengeDuration(String? value) {
    if (value == null || value.trim().isEmpty) return ' Duration is required';
    return null;
  }

  String? validateChallengeBuyAmount(String? value) {
    if (value == null || value.trim().isEmpty) return 'Buy amount is required';
    return null;
  }

  String? validateMinParticipants(String? value) {
    if (value == null || value.trim().isEmpty) return 'Min participants is required';
    return null;
  }

  String? validateChallengeStartDate(String? value) {
    if (value == null || value.trim().isEmpty) return 'Start date is required';
    return null;
  }
}
