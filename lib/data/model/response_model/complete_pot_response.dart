import 'dart:ui';

class CompletedPotsResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final CompletedPotsData? data;

  CompletedPotsResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory CompletedPotsResponse.fromJson(Map<String, dynamic> json) {
    return CompletedPotsResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? CompletedPotsData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class CompletedPotsData {
  final int? totalDocuments;
  final int? totalPages;
  final int? currentPage;
  final List<CompletedPotItem>? data;

  CompletedPotsData({
    this.totalDocuments,
    this.totalPages,
    this.currentPage,
    this.data,
  });

  factory CompletedPotsData.fromJson(Map<String, dynamic> json) {
    return CompletedPotsData(
      totalDocuments: json['totalDocuments'],
      totalPages: json['totalPages'],
      currentPage: json['currentPage'],
      data: json['data'] != null
          ? List<CompletedPotItem>.from(json['data'].map((x) => CompletedPotItem.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'totalDocuments': totalDocuments,
    'totalPages': totalPages,
    'currentPage': currentPage,
    'data': data?.map((x) => x.toJson()).toList(),
  };
}

class CompletedPotItem {
  final String? id;
  final PotDetails? potId;
  final String? userId;
  final String? status;
  final int? amount;
  final int? ownamount;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  List<Color>? gradient;
  Color? categoryBg;
  Color? categoryText;

  CompletedPotItem({
    this.id,
    this.potId,
    this.userId,
    this.status,
    this.amount,
    this.ownamount,
    this.createdAt,
    this.updatedAt,
    this.v,

    this.gradient,
    this.categoryBg,
    this.categoryText,
  });

  factory CompletedPotItem.fromJson(Map<String, dynamic> json) {
    return CompletedPotItem(
      id: json['_id'],
      potId: json['potId'] != null ? PotDetails.fromJson(json['potId']) : null,
      userId: json['userId'],
      status: json['status'],
      amount: json['amount'],
      ownamount: json['ownamount'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'potId': potId?.toJson(),
    'userId': userId,
    'status': status,
    'amount': amount,
    'ownamount': ownamount,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    '__v': v,
  };
}

class PotDetails {
  final String? id;
  final String? title;
  final int? amount;
  final String? image;
  final int? totalparticipents;
  final int? totalPot;

  PotDetails({
    this.id,
    this.title,
    this.amount,
    this.image,
    this.totalparticipents,
    this.totalPot,
  });

  factory PotDetails.fromJson(Map<String, dynamic> json) {
    return PotDetails(
      id: json['_id'],
      title: json['title'],
      amount: json['amount'],
      image: json['image'],
      totalparticipents: json['totalparticipents'],
      totalPot: json['totalPot'],
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'title': title,
    'amount': amount,
    'image': image,
    'totalparticipents': totalparticipents,
    'totalPot': totalPot,
  };
}
