class GetPotDetailResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final PotData? data;

  GetPotDetailResponseModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory GetPotDetailResponseModel.fromJson(Map<String, dynamic> json) {
    return GetPotDetailResponseModel(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? PotData.fromJson(json['data']) : null,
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

class PotData {
  final String? id;
  UserId? userId;
  final String? title;
  final String? description;
  final ChallengeCategory? challengeCategory;
  final int? duration;
  final num? amount;
  final int? minParticipants;
  final int? maxParticipants;
  final String? image;
  final String? startDate;
  final String? createdBy;
  final String? paidChallenge;
  final String? payout;
  final String? makeChallenge;
  final String? status;
  final List<String>? rules;
  final int? totalParticipants;
  final num? totalPot;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  PotData({
    this.id,
    this.userId,
    this.title,
    this.description,
    this.challengeCategory,
    this.duration,
    this.amount,
    this.minParticipants,
    this.maxParticipants,
    this.image,
    this.startDate,
    this.createdBy,
    this.paidChallenge,
    this.payout,
    this.makeChallenge,
    this.status,
    this.rules,
    this.totalParticipants,
    this.totalPot,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory PotData.fromJson(Map<String, dynamic> json) {
    return PotData(
      id: json['_id'] as String?,
      userId: json['userId'] != null && json['userId'] is Map<String, dynamic>
          ? UserId.fromJson(json['userId'])
          : null,
      title: json['title'] as String?,
      description: json['description'] as String?,
      challengeCategory: json['challengeCategory'] != null
          ? ChallengeCategory.fromJson(json['challengeCategory'])
          : null,
      duration: json['duration'] as int?,
      amount: json['amount'] != null ? num.tryParse(json['amount'].toString()) : null,
      minParticipants: json['Minperticipants'] as int?,
      maxParticipants: json['Maxperticipants'] as int?,
      image: json['image'] as String?,
      startDate: json['StartDate'] as String?,
      createdBy: json['Created'] as String?,
      paidChallenge: json['paidChalleng'] as String?,
      payout: json['payout'] as String?,
      makeChallenge: json['makechallenge'] as String?,
      status: json['status'] as String?,
      rules: (json['rules'] as List?)?.map((e) => e.toString()).toList(),
      totalParticipants: json['totalparticipents'] as int?,
      totalPot: json['totalPot'] != null ? num.tryParse(json['totalPot'].toString()) : null,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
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
      'StartDate': startDate,
      'Created': createdBy,
      'paidChalleng': paidChallenge,
      'payout': payout,
      'makechallenge': makeChallenge,
      'status': status,
      'rules': rules,
      'totalparticipents': totalParticipants,
      'totalPot': totalPot,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class UserId {
  final String? id;
  final String? email;
  final String? accessToken;
  final bool? isBlocked;
  final bool? isDeleted;
  final bool? isEmailVerified;
  final bool? isOtpVerified;
  final bool? isQuestionsCompleted;
  final String? name;
  final String? type;
  final String? userType;
  final String? profilePhoto;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  UserId({
    this.id,
    this.email,
    this.accessToken,
    this.isBlocked,
    this.isDeleted,
    this.isEmailVerified,
    this.isOtpVerified,
    this.isQuestionsCompleted,
    this.name,
    this.type,
    this.userType,
    this.profilePhoto,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory UserId.fromJson(Map<String, dynamic> json) {
    return UserId(
      id: json['_id'] as String?,
      email: json['email'] as String?,
      accessToken: json['accessToken'] as String?,
      isBlocked: json['isBlocked'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      isOtpVerified: json['isOtpVerified'] as bool?,
      isQuestionsCompleted: json['isQuestionsCompleted'] as bool?,
      name: json['name'] as String?,
      type: json['type'] as String?,
      userType: json['userType'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
      'accessToken': accessToken,
      'isBlocked': isBlocked,
      'isDeleted': isDeleted,
      'isEmailVerified': isEmailVerified,
      'isOtpVerified': isOtpVerified,
      'isQuestionsCompleted': isQuestionsCompleted,
      'name': name,
      'type': type,
      'userType': userType,
      'profilePhoto': profilePhoto,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class ChallengeCategory {
  final String? id;
  final String? type;
  final String? content;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  ChallengeCategory({
    this.id,
    this.type,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ChallengeCategory.fromJson(Map<String, dynamic> json) {
    return ChallengeCategory(
      id: json['_id'] as String?,
      type: json['type'] as String?,
      content: json['content'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'type': type,
      'content': content,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
