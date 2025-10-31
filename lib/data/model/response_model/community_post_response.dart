class CommunityPostResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final CommunityData? data;

  CommunityPostResponseModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory CommunityPostResponseModel.fromJson(Map<String, dynamic> json) {
    return CommunityPostResponseModel(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? CommunityData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class CommunityData {
  final int? totalDocuments;
  final int? totalPages;
  final int? currentPage;
  final List<CommunityItem>? data;

  CommunityData({
    this.totalDocuments,
    this.totalPages,
    this.currentPage,
    this.data,
  });

  factory CommunityData.fromJson(Map<String, dynamic> json) {
    return CommunityData(
      totalDocuments: json['totalDocuments'] as int?,
      totalPages: json['totalPages'] as int?,
      currentPage: json['currentPage'] as int?,
      data: (json['data'] as List?)
          ?.map((e) => CommunityItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'totalDocuments': totalDocuments,
    'totalPages': totalPages,
    'currentPage': currentPage,
    'data': data?.map((e) => e.toJson()).toList(),
  };
}

class CommunityItem {
  final String? id;
  final PotId? potId;
  final UserId? userId;
  final String? post;
  final String? type;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  CommunityItem({
    this.id,
    this.potId,
    this.userId,
    this.post,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CommunityItem.fromJson(Map<String, dynamic> json) {
    return CommunityItem(
      id: json['_id'] as String?,
      potId: json['potId'] != null
          ? PotId.fromJson(json['potId'])
          : null,
      userId: json['userId'] != null
          ? UserId.fromJson(json['userId'])
          : null,
      post: json['post'] as String?,
      type: json['type'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'potId': potId?.toJson(),
    'userId': userId?.toJson(),
    'post': post,
    'type': type,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': v,
  };
}

class PotId {
  final String? id;
  final String? title;
  final num? amount;
  final String? image;
  final String? startDate;
  final String? status;
  final num? totalParticipants;
  final num? totalPot;

  PotId({
    this.id,
    this.title,
    this.amount,
    this.image,
    this.startDate,
    this.status,
    this.totalParticipants,
    this.totalPot,
  });

  factory PotId.fromJson(Map<String, dynamic> json) {
    return PotId(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      amount: json['amount'],
      image: json['image'] as String?,
      startDate: json['StartDate'] as String?,
      status: json['status'] as String?,
      totalParticipants: json['totalparticipents'],
      totalPot: json['totalPot'],
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'title': title,
    'amount': amount,
    'image': image,
    'StartDate': startDate,
    'status': status,
    'totalparticipents': totalParticipants,
    'totalPot': totalPot,
  };
}

class UserId {
  final String? id;
  final String? name;
  final String? profilePhoto;

  UserId({
    this.id,
    this.name,
    this.profilePhoto,
  });

  factory UserId.fromJson(Map<String, dynamic> json) {
    return UserId(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      profilePhoto: json['profilePhoto']  );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'profilePhoto': profilePhoto,
  };
}
