import 'dart:ui';

class ActivePotsResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final ActivePotsData? data;

  ActivePotsResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory ActivePotsResponse.fromJson(Map<String, dynamic> json) {
    return ActivePotsResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? ActivePotsData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ActivePotsData {
  final int? totalDocuments;
  final int? totalPages;
  final int? currentPage;
  final List<ActivePotItem>? data;

  ActivePotsData({
    this.totalDocuments,
    this.totalPages,
    this.currentPage,
    this.data,
  });

  factory ActivePotsData.fromJson(Map<String, dynamic> json) {
    return ActivePotsData(
      totalDocuments: json['totalDocuments'],
      totalPages: json['totalPages'],
      currentPage: json['currentPage'],
      data: (json['data'] as List?)
          ?.map((e) => ActivePotItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalDocuments': totalDocuments,
      'totalPages': totalPages,
      'currentPage': currentPage,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class ActivePotItem {
  final String? id;
  final PotId? potId;
  final String? userId;
  final String? status;
  final double? amount;
  final double? ownAmount;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  List<Color>? gradient;
  Color? categoryBg;
  Color? categoryText;

  ActivePotItem({
    this.id,
    this.potId,
    this.userId,
    this.status,
    this.amount,
    this.ownAmount,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.gradient,
    this.categoryBg,
    this.categoryText,
  });

  factory ActivePotItem.fromJson(Map<String, dynamic> json) {
    return ActivePotItem(
      id: json['_id'],
      potId: json['potId'] != null ? PotId.fromJson(json['potId']) : null,
      userId: json['userId'],
      status: json['status'],
      amount: (json['amount'] as num?)?.toDouble(),
      ownAmount: (json['ownamount'] as num?)?.toDouble(),
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'potId': potId?.toJson(),
      'userId': userId,
      'status': status,
      'amount': amount,
      'ownamount': ownAmount,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class PotId {
  final int? totalPot;
  final String? id;
  final String? title;
  final String? description;
  final ChallengeCategory? challengeCategory;
  final double? amount;
  final String? image;
  final int? totalParticipants;

  PotId({
    this.totalPot,
    this.id,
    this.title,
    this.description,
    this.challengeCategory,
    this.amount,
    this.image,
    this.totalParticipants,
  });

  factory PotId.fromJson(Map<String, dynamic> json) {
    return PotId(
      totalPot: json['totalPot'],
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      challengeCategory: json['challengeCategory'] != null
          ? ChallengeCategory.fromJson(json['challengeCategory'])
          : null,
      amount: (json['amount'] as num?)?.toDouble(),
      image: json['image'],
      totalParticipants: json['totalparticipents'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalPot': totalPot,
      '_id': id,
      'title': title,
      'description': description,
      'challengeCategory': challengeCategory?.toJson(),
      'amount': amount,
      'image': image,
      'totalparticipents': totalParticipants,
    };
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
