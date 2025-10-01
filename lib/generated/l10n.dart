// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Sign in`
  String get signIn {
    return Intl.message('Sign in', name: 'signIn', desc: '', args: []);
  }

  /// `Welcome back,`
  String get welcomeBack {
    return Intl.message(
      'Welcome back,',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Email Id*`
  String get emailId {
    return Intl.message('Email Id*', name: 'emailId', desc: '', args: []);
  }

  /// `Password*`
  String get password {
    return Intl.message('Password*', name: 'password', desc: '', args: []);
  }

  /// `Forgot Password? `
  String get forgotPassword {
    return Intl.message(
      'Forgot Password? ',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Don’t have an account? `
  String get dontHaveAnAccount {
    return Intl.message(
      'Don’t have an account? ',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Create your account`
  String get createYourAccount {
    return Intl.message(
      'Create your account',
      name: 'createYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Full Name*`
  String get fullName {
    return Intl.message('Full Name*', name: 'fullName', desc: '', args: []);
  }

  /// `Create Password`
  String get createPassword {
    return Intl.message(
      'Create Password',
      name: 'createPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueButton {
    return Intl.message('Continue', name: 'continueButton', desc: '', args: []);
  }

  /// `Already have an account? `
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account? ',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Clock-In`
  String get clockin {
    return Intl.message('Clock-In', name: 'clockin', desc: '', args: []);
  }

  /// `Explore`
  String get explore {
    return Intl.message('Explore', name: 'explore', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Don’t Just Start.`
  String get dontJustStart {
    return Intl.message(
      'Don’t Just Start.',
      name: 'dontJustStart',
      desc: '',
      args: [],
    );
  }

  /// `Sworn Helps You Finish.`
  String get swornHelpsYouFinish {
    return Intl.message(
      'Sworn Helps You Finish.',
      name: 'swornHelpsYouFinish',
      desc: '',
      args: [],
    );
  }

  /// `Create an account`
  String get createAnAccount {
    return Intl.message(
      'Create an account',
      name: 'createAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Overview`
  String get overview {
    return Intl.message('Overview', name: 'overview', desc: '', args: []);
  }

  /// `Badges`
  String get badges {
    return Intl.message('Badges', name: 'badges', desc: '', args: []);
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Current Goal`
  String get currentGoal {
    return Intl.message(
      'Current Goal',
      name: 'currentGoal',
      desc: '',
      args: [],
    );
  }

  /// `Add Goal`
  String get addGoal {
    return Intl.message('Add Goal', name: 'addGoal', desc: '', args: []);
  }

  /// `Current Streak`
  String get currentStreak {
    return Intl.message(
      'Current Streak',
      name: 'currentStreak',
      desc: '',
      args: [],
    );
  }

  /// `Longest Streak`
  String get longestStreak {
    return Intl.message(
      'Longest Streak',
      name: 'longestStreak',
      desc: '',
      args: [],
    );
  }

  /// `Goals Completed`
  String get goalsCompleted {
    return Intl.message(
      'Goals Completed',
      name: 'goalsCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Days Active`
  String get daysActive {
    return Intl.message('Days Active', name: 'daysActive', desc: '', args: []);
  }

  /// `day streak`
  String get DayStreak {
    return Intl.message('day streak', name: 'DayStreak', desc: '', args: []);
  }

  /// `complete`
  String get Complete {
    return Intl.message('complete', name: 'Complete', desc: '', args: []);
  }

  /// `Recent Badges`
  String get recentBadges {
    return Intl.message(
      'Recent Badges',
      name: 'recentBadges',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Verify your account`
  String get verifyYourAccount {
    return Intl.message(
      'Verify your account',
      name: 'verifyYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter the OTP you received on your email id `
  String get enterTheOtpYouReceivedOnYourEmailId {
    return Intl.message(
      'Enter the OTP you received on your email id ',
      name: 'enterTheOtpYouReceivedOnYourEmailId',
      desc: '',
      args: [],
    );
  }

  /// `Resend Code`
  String get resendCode {
    return Intl.message('Resend Code', name: 'resendCode', desc: '', args: []);
  }

  /// `Didn’t receive a code? `
  String get didntReceiveACode {
    return Intl.message(
      'Didn’t receive a code? ',
      name: 'didntReceiveACode',
      desc: '',
      args: [],
    );
  }

  /// `resend code in `
  String get resendCodeIn {
    return Intl.message(
      'resend code in ',
      name: 'resendCodeIn',
      desc: '',
      args: [],
    );
  }

  /// `Let’s Get Started!`
  String get letsGetStarted {
    return Intl.message(
      'Let’s Get Started!',
      name: 'letsGetStarted',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
