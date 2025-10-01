import 'package:shared_preferences/shared_preferences.dart';


class AppStorage {
  static final AppStorage _instance = AppStorage._internal();
  late SharedPreferences _prefs;

  factory AppStorage() {
    return _instance;
  }

  AppStorage._internal();

  static const String _tokenKey = 'auth_token';
  static const String _isLoggedIn = 'isLoggedIn';
  static const String _profilePhoto = 'profilePhoto';
  static const String _userId = 'userId';
  static const String _userName = 'userName';
  static const String _userEmail = 'userEmail';
  static const String _languageCode = 'language_code';
  static const String _isQuestionsCompleted = 'isQuestionsCompleted';
  static const String _isOtpVerified = 'isOtpVerified';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveLanguage(String langCode) async {
    await _prefs.setString(_languageCode, langCode);
  }

  String? getLanguage() {
    return _prefs.getString(_languageCode);
  }

  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userId, userId);
  }

  String? getUserId() => _prefs.getString(_userId);

  Future<void> saveUserName(String name) async {
    await _prefs.setString(_userName, name);
  }

  String? getUserName() => _prefs.getString(_userName);

  Future<void> saveUserEmail(String email) async {
    await _prefs.setString(_userEmail, email);
  }

  String? getUserEmail() => _prefs.getString(_userEmail);

  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  Future<void> saveIsQuestionCompleted(bool isQuestion) async {
    await _prefs.setBool(_isQuestionsCompleted, isQuestion);
  }

  bool? getIsQuestionCompleted() {
    return _prefs.getBool(_isQuestionsCompleted);
  }

  Future<void> saveIsUserLoggedIn(bool isOtpVerified) async {
    await _prefs.setBool(_isOtpVerified, isOtpVerified);
  }

  bool? getIsUserLoggedIn() {
    return _prefs.getBool(_isOtpVerified);
  }

  Future<void> saveProfile(String profile) async {
    await _prefs.setString(_profilePhoto, profile);
  }

  String? getProfile() {
    return _prefs.getString(_profilePhoto);
  }

  Future<void> setLoggedIn(bool isLogged) async {
    await _prefs.setBool(_isLoggedIn, isLogged);
  }

  bool? getLoggedIn() {
    return _prefs.getBool(_isLoggedIn);
  }



  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
