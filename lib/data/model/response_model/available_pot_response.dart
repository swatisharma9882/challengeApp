import 'dart:ui';

class AvailablePotResponse {
  final int statusCode;
  final bool status;
  final String message;
  final List<AvailablePotItem> data;

  AvailablePotResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory AvailablePotResponse.fromJson(Map<String, dynamic> json) {
    return AvailablePotResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => AvailablePotItem.fromJson(item))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}


class AvailablePotItem {
  final String id;
  final String userId;
  final String title;
  final String description;
  final ChallengeCategory? challengeCategory;
  final int duration;
  final num? amount;
  final int minParticipants;
  final int maxParticipants;
  final String image;
  final String createdBy;
  final String paidChallenge;
  final String payout;
  final String makeChallenge;
  final String status;
  final List<String> rules;
  final int totalParticipants;
  final int? totalPot;
  final DateTime startDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;


  List<Color>? gradient;
  Color? categoryBg;
  Color? categoryText;

  AvailablePotItem({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    this.challengeCategory,
    required this.duration,
    this.amount,
    required this.minParticipants,
    required this.maxParticipants,
    required this.image,
    required this.createdBy,
    required this.paidChallenge,
    required this.payout,
    required this.makeChallenge,
    required this.status,
    required this.rules,
    required this.totalParticipants,
    this.totalPot,
    required this.startDate,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.gradient,
    this.categoryBg,
    this.categoryText,
  });

  factory AvailablePotItem.fromJson(Map<String, dynamic> json) {
    return AvailablePotItem(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      challengeCategory: json['challengeCategory'] != null
          ? ChallengeCategory.fromJson(json['challengeCategory'])
          : null,
      duration: json['duration'] ?? 0,
      amount: json['amount'],
      minParticipants: json['Minperticipants'] ?? 0,
      maxParticipants: json['Maxperticipants'] ?? 0,
      image: json['image'] ?? '',
      createdBy: json['Created'] ?? '',
      paidChallenge: json['paidChalleng'] ?? '',
      payout: json['payout'] ?? '',
      makeChallenge: json['makechallenge'] ?? '',
      status: json['status'] ?? '',
      rules: (json['rules'] as List<dynamic>?)
          ?.map((rule) => rule.toString())
          .toList() ??
          [],
      totalParticipants: json['totalparticipents'] ?? 0,
      totalPot: json['totalPot'],
      startDate: DateTime.tryParse(json['StartDate'] ?? '') ?? DateTime.now(),
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'challengeCategory': challengeCategory?.toJson(),
      'duration': duration,
      'amount': amount,
      'Minperticipants': minParticipants,
      'Maxperticipants': maxParticipants,
      'image': image,
      'Created': createdBy,
      'paidChalleng': paidChallenge,
      'payout': payout,
      'makechallenge': makeChallenge,
      'status': status,
      'rules': rules,
      'totalparticipents': totalParticipants,
      'totalPot': totalPot,
      'StartDate': startDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}

class ChallengeCategory {
  final String id;
  final String content;

  ChallengeCategory({
    required this.id,
    required this.content,
  });

  factory ChallengeCategory.fromJson(Map<String, dynamic> json) {
    return ChallengeCategory(
      id: json['_id'] ?? '',
      content: json['content'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'content': content,
    };
  }
}

