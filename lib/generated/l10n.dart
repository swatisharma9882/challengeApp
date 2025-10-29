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

  /// `Daily Check-in`
  String get dailyCheckin {
    return Intl.message(
      'Daily Check-in',
      name: 'dailyCheckin',
      desc: '',
      args: [],
    );
  }

  /// `Check-in`
  String get checkin {
    return Intl.message('Check-in', name: 'checkin', desc: '', args: []);
  }

  /// `Select Goal to Update`
  String get selectGoalToUpdate {
    return Intl.message(
      'Select Goal to Update',
      name: 'selectGoalToUpdate',
      desc: '',
      args: [],
    );
  }

  /// `No Phone Hour Challenge`
  String get noPhoneHourChallenge {
    return Intl.message(
      'No Phone Hour Challenge',
      name: 'noPhoneHourChallenge',
      desc: '',
      args: [],
    );
  }

  /// `Track your progress and maintain your streak.`
  String get trackYourProgressAndMaintainYourStreak {
    return Intl.message(
      'Track your progress and maintain your streak.',
      name: 'trackYourProgressAndMaintainYourStreak',
      desc: '',
      args: [],
    );
  }

  /// `Take a Photo`
  String get takeAPhoto {
    return Intl.message('Take a Photo', name: 'takeAPhoto', desc: '', args: []);
  }

  /// `Capture proof of your progress`
  String get captureProofOfYourProgress {
    return Intl.message(
      'Capture proof of your progress',
      name: 'captureProofOfYourProgress',
      desc: '',
      args: [],
    );
  }

  /// `Open Camera`
  String get openCamera {
    return Intl.message('Open Camera', name: 'openCamera', desc: '', args: []);
  }

  /// `"The only impossible journey is the one you never begin." - Tony Robbins`
  String get theOnlyImpossibleJourneyIsTheOneYouNeverBegin {
    return Intl.message(
      '"The only impossible journey is the one you never begin." - Tony Robbins',
      name: 'theOnlyImpossibleJourneyIsTheOneYouNeverBegin',
      desc: '',
      args: [],
    );
  }

  /// `Complete Check-In`
  String get completeCheckin {
    return Intl.message(
      'Complete Check-In',
      name: 'completeCheckin',
      desc: '',
      args: [],
    );
  }

  /// `Grace Period: {hours} hours remaining`
  String gracePeriodRemaining(Object hours) {
    return Intl.message(
      'Grace Period: $hours hours remaining',
      name: 'gracePeriodRemaining',
      desc: '',
      args: [hours],
    );
  }

  /// `Good Morning,\n`
  String get goodMorningn {
    return Intl.message(
      'Good Morning,\n',
      name: 'goodMorningn',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get day {
    return Intl.message('Day', name: 'day', desc: '', args: []);
  }

  /// `Ready to crush your goals today?`
  String get readyToCrushYourGoalsToday {
    return Intl.message(
      'Ready to crush your goals today?',
      name: 'readyToCrushYourGoalsToday',
      desc: '',
      args: [],
    );
  }

  /// `Lao Tzu`
  String get laoTzu {
    return Intl.message('Lao Tzu', name: 'laoTzu', desc: '', args: []);
  }

  /// `“The journey of a thousand miles begins\nwith a single step.”`
  String get theJourneyOfAThousandMilesBeginsnwithASingleStep {
    return Intl.message(
      '“The journey of a thousand miles begins\nwith a single step.”',
      name: 'theJourneyOfAThousandMilesBeginsnwithASingleStep',
      desc: '',
      args: [],
    );
  }

  /// `RECOMMENDED`
  String get recommended {
    return Intl.message('RECOMMENDED', name: 'recommended', desc: '', args: []);
  }

  /// `/ month`
  String get month {
    return Intl.message('/ month', name: 'month', desc: '', args: []);
  }

  /// `*Start your 15-day Free Trial today!`
  String get startYour15dayFreeTrialToday {
    return Intl.message(
      '*Start your 15-day Free Trial today!',
      name: 'startYour15dayFreeTrialToday',
      desc: '',
      args: [],
    );
  }

  /// `Sworn Plus\n(Premium Power)`
  String get swornPlusnpremiumPower {
    return Intl.message(
      'Sworn Plus\n(Premium Power)',
      name: 'swornPlusnpremiumPower',
      desc: '',
      args: [],
    );
  }

  /// `Accountability Upgrades`
  String get accountabilityUpgrades {
    return Intl.message(
      'Accountability Upgrades',
      name: 'accountabilityUpgrades',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited Goals (no cap)`
  String get unlimitedGoalsNoCap {
    return Intl.message(
      'Unlimited Goals (no cap)',
      name: 'unlimitedGoalsNoCap',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited Challenges (join or create without restriction)`
  String get unlimitedChallengesJoinOrCreateWithoutRestriction {
    return Intl.message(
      'Unlimited Challenges (join or create without restriction)',
      name: 'unlimitedChallengesJoinOrCreateWithoutRestriction',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited Groups (create & join as many as you want)`
  String get unlimitedGroupsCreateJoinAsManyAsYouWant {
    return Intl.message(
      'Unlimited Groups (create & join as many as you want)',
      name: 'unlimitedGroupsCreateJoinAsManyAsYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Verification Badge`
  String get verificationBadge {
    return Intl.message(
      'Verification Badge',
      name: 'verificationBadge',
      desc: '',
      args: [],
    );
  }

  /// `Premium/Invite-Only Groups`
  String get premiuminviteonlyGroups {
    return Intl.message(
      'Premium/Invite-Only Groups',
      name: 'premiuminviteonlyGroups',
      desc: '',
      args: [],
    );
  }

  /// `Basic`
  String get basic {
    return Intl.message('Basic', name: 'basic', desc: '', args: []);
  }

  /// `Free`
  String get free {
    return Intl.message('Free', name: 'free', desc: '', args: []);
  }

  /// `Join up to 5 Groups (public or private)`
  String get joinUpTo5GroupsPublicOrPrivate {
    return Intl.message(
      'Join up to 5 Groups (public or private)',
      name: 'joinUpTo5GroupsPublicOrPrivate',
      desc: '',
      args: [],
    );
  }

  /// `Join up to 5 Challenges`
  String get joinUpTo5Challenges {
    return Intl.message(
      'Join up to 5 Challenges',
      name: 'joinUpTo5Challenges',
      desc: '',
      args: [],
    );
  }

  /// `Community Feed Access (post, like, comment, cheer others)`
  String get communityFeedAccessPostLikeCommentCheerOthers {
    return Intl.message(
      'Community Feed Access (post, like, comment, cheer others)',
      name: 'communityFeedAccessPostLikeCommentCheerOthers',
      desc: '',
      args: [],
    );
  }

  /// `Basic Streak Tracking (30-day history, simple reminders)`
  String get basicStreakTracking30dayHistorySimpleReminders {
    return Intl.message(
      'Basic Streak Tracking (30-day history, simple reminders)',
      name: 'basicStreakTracking30dayHistorySimpleReminders',
      desc: '',
      args: [],
    );
  }

  /// `12 Grace period / (streak saver)`
  String get GracePeriodStreakSaver {
    return Intl.message(
      '12 Grace period / (streak saver)',
      name: 'GracePeriodStreakSaver',
      desc: '',
      args: [],
    );
  }

  /// `Unlock More with Sworn Plus`
  String get unlockMoreWithSwornPlus {
    return Intl.message(
      'Unlock More with Sworn Plus',
      name: 'unlockMoreWithSwornPlus',
      desc: '',
      args: [],
    );
  }

  /// `Community Updates`
  String get communityUpdates {
    return Intl.message(
      'Community Updates',
      name: 'communityUpdates',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message('View all', name: 'viewAll', desc: '', args: []);
  }

  /// `Top Streakers This Week`
  String get topStreakersThisWeek {
    return Intl.message(
      'Top Streakers This Week',
      name: 'topStreakersThisWeek',
      desc: '',
      args: [],
    );
  }

  /// `Record a Video`
  String get recordAVideo {
    return Intl.message(
      'Record a Video',
      name: 'recordAVideo',
      desc: '',
      args: [],
    );
  }

  /// `Write about you progress`
  String get writeAboutYouProgress {
    return Intl.message(
      'Write about you progress',
      name: 'writeAboutYouProgress',
      desc: '',
      args: [],
    );
  }

  /// `Share Your Journey With Words`
  String get shareYourJourneyWithWords {
    return Intl.message(
      'Share Your Journey With Words',
      name: 'shareYourJourneyWithWords',
      desc: '',
      args: [],
    );
  }

  /// `Write Here`
  String get writeHere {
    return Intl.message('Write Here', name: 'writeHere', desc: '', args: []);
  }

  /// `Community Challenges`
  String get communityChallenges {
    return Intl.message(
      'Community Challenges',
      name: 'communityChallenges',
      desc: '',
      args: [],
    );
  }

  /// `Put money on your goals and win big!`
  String get putMoneyOnYourGoalsAndWinBig {
    return Intl.message(
      'Put money on your goals and win big!',
      name: 'putMoneyOnYourGoalsAndWinBig',
      desc: '',
      args: [],
    );
  }

  /// `Explore Pots`
  String get explorePots {
    return Intl.message(
      'Explore Pots',
      name: 'explorePots',
      desc: '',
      args: [],
    );
  }

  /// `Category Leaderboards`
  String get categoryLeaderboards {
    return Intl.message(
      'Category Leaderboards',
      name: 'categoryLeaderboards',
      desc: '',
      args: [],
    );
  }

  /// `Leaderboard`
  String get leaderboard {
    return Intl.message('Leaderboard', name: 'leaderboard', desc: '', args: []);
  }

  /// `Pot Split with:`
  String get potSplitWith {
    return Intl.message(
      'Pot Split with:',
      name: 'potSplitWith',
      desc: '',
      args: [],
    );
  }

  /// `Performance Based`
  String get performanceBased {
    return Intl.message(
      'Performance Based',
      name: 'performanceBased',
      desc: '',
      args: [],
    );
  }

  /// `Challenge pots`
  String get challengePots {
    return Intl.message(
      'Challenge pots',
      name: 'challengePots',
      desc: '',
      args: [],
    );
  }

  /// `Challenge Pots`
  String get challengesPots {
    return Intl.message(
      'Challenge Pots',
      name: 'challengesPots',
      desc: '',
      args: [],
    );
  }

  /// `Pots`
  String get pots {
    return Intl.message('Pots', name: 'pots', desc: '', args: []);
  }

  /// `Challenge Title`
  String get challengeTitle {
    return Intl.message(
      'Challenge Title',
      name: 'challengeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Challenge Details`
  String get challengeDetails {
    return Intl.message(
      'Challenge Details',
      name: 'challengeDetails',
      desc: '',
      args: [],
    );
  }

  /// `Step 1 of 3`
  String get step1Of3 {
    return Intl.message('Step 1 of 3', name: 'step1Of3', desc: '', args: []);
  }

  /// `Create Challenge Pot`
  String get createChallengePot {
    return Intl.message(
      'Create Challenge Pot',
      name: 'createChallengePot',
      desc: '',
      args: [],
    );
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Step 2 of 3`
  String get step2Of3 {
    return Intl.message('Step 2 of 3', name: 'step2Of3', desc: '', args: []);
  }

  /// `Challenge Settings`
  String get challengeSettings {
    return Intl.message(
      'Challenge Settings',
      name: 'challengeSettings',
      desc: '',
      args: [],
    );
  }

  /// `Duration (days)`
  String get durationDays {
    return Intl.message(
      'Duration (days)',
      name: 'durationDays',
      desc: '',
      args: [],
    );
  }

  /// `Buy-in Amount`
  String get buyInAmount {
    return Intl.message(
      'Buy-in Amount',
      name: 'buyInAmount',
      desc: '',
      args: [],
    );
  }

  /// `Buy-in Amount`
  String get buyinAmount {
    return Intl.message(
      'Buy-in Amount',
      name: 'buyinAmount',
      desc: '',
      args: [],
    );
  }

  /// `Min Participants`
  String get minParticipants {
    return Intl.message(
      'Min Participants',
      name: 'minParticipants',
      desc: '',
      args: [],
    );
  }

  /// `Max Participants`
  String get maxParticipants {
    return Intl.message(
      'Max Participants',
      name: 'maxParticipants',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDate {
    return Intl.message('Start Date', name: 'startDate', desc: '', args: []);
  }

  /// `Payout Structure`
  String get payoutStructure {
    return Intl.message(
      'Payout Structure',
      name: 'payoutStructure',
      desc: '',
      args: [],
    );
  }

  /// `Equal Split`
  String get equalSplit {
    return Intl.message('Equal Split', name: 'equalSplit', desc: '', args: []);
  }

  /// `All winners receive equal share of the pot`
  String get allWinnersReceiveEqualShareOfThePot {
    return Intl.message(
      'All winners receive equal share of the pot',
      name: 'allWinnersReceiveEqualShareOfThePot',
      desc: '',
      args: [],
    );
  }

  /// `Payouts based on streak strength and completion quality`
  String get payoutsBasedOnStreakStrengthAndCompletionQuality {
    return Intl.message(
      'Payouts based on streak strength and completion quality',
      name: 'payoutsBasedOnStreakStrengthAndCompletionQuality',
      desc: '',
      args: [],
    );
  }

  /// `Total Pot`
  String get totalPot {
    return Intl.message('Total Pot', name: 'totalPot', desc: '', args: []);
  }

  /// `Potential Winner Payout`
  String get potentialWinnerPayout {
    return Intl.message(
      'Potential Winner Payout',
      name: 'potentialWinnerPayout',
      desc: '',
      args: [],
    );
  }

  /// `Next: Rules & Review`
  String get nextRulesReview {
    return Intl.message(
      'Next: Rules & Review',
      name: 'nextRulesReview',
      desc: '',
      args: [],
    );
  }

  /// `Step 3 of 3`
  String get step3Of3 {
    return Intl.message('Step 3 of 3', name: 'step3Of3', desc: '', args: []);
  }

  /// `Challenge Rules`
  String get challengeRules {
    return Intl.message(
      'Challenge Rules',
      name: 'challengeRules',
      desc: '',
      args: [],
    );
  }

  /// `Add Rule`
  String get addRule {
    return Intl.message('Add Rule', name: 'addRule', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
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
