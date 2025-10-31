import 'dart:ui';

class ChallengeListResponse {
  final int statusCode;
  final bool status;
  final String message;
  final List<ChallengeData> data;

  ChallengeListResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory ChallengeListResponse.fromJson(Map<String, dynamic> json) {
    return ChallengeListResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => ChallengeData.fromJson(e))
          .toList(),
    );
  }
}

class ChallengeData {
  final String id;
  final String userId;
  final String title;
  final String description;
  final ChallengeCategory? challengeCategory;
  final int duration;
  final dynamic amount;
  final int minParticipants;
  final int maxParticipants;
  final String image;
  final DateTime startDate;
  final String created;
  final String paidChallenge;
  final String payout;
  final String makeChallenge;
  final String status;
  final List<String> rules;
  final int totalParticipants;
  final int totalPot;
  final DateTime createdAt;
  final DateTime updatedAt;

  List<Color>? gradient;
  Color? categoryBg;
  Color? categoryText;

  ChallengeData({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.challengeCategory,
    required this.duration,
    required this.amount,
    required this.minParticipants,
    required this.maxParticipants,
    required this.image,
    required this.startDate,
    required this.created,
    required this.paidChallenge,
    required this.payout,
    required this.makeChallenge,
    required this.status,
    required this.rules,
    required this.totalParticipants,
    required this.totalPot,
    required this.createdAt,
    required this.updatedAt,

    this.gradient,
    this.categoryBg,
    this.categoryText,
  });

  factory ChallengeData.fromJson(Map<String, dynamic> json) {
    return ChallengeData(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      challengeCategory: json['challengeCategory'] != null
          ? ChallengeCategory.fromJson(json['challengeCategory'])
          : null,
      duration: json['duration'] ?? 0,
      amount: json['amount']??0,
      minParticipants: json['Minperticipants'] ?? 0,
      maxParticipants: json['Maxperticipants'] ?? 0,
      image: json['image'] ?? '',
      startDate: DateTime.tryParse(json['StartDate'] ?? '') ?? DateTime.now(),
      created: json['Created'] ?? '',
      paidChallenge: json['paidChalleng'] ?? '',
      payout: json['payout'] ?? '',
      makeChallenge: json['makechallenge'] ?? '',
      status: json['status'] ?? '',
      rules: (json['rules'] as List)
          .map((e) => e.toString())
          .toList(),
      totalParticipants: json['totalparticipents'] ?? 0,
      totalPot: json['totalPot'] ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }
}


class ChallengeCategory {
  final String? id;
  final String? content;

  ChallengeCategory({
    this.id,
    this.content,
  });

  factory ChallengeCategory.fromJson(Map<String, dynamic> json) {
    return ChallengeCategory(
      id: json['_id'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'content': content,
    };
  }
}
