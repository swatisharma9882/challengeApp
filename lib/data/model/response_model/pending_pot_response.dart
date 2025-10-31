class PendingPotResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final List<PendingPotData>? data;

  PendingPotResponseModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory PendingPotResponseModel.fromJson(Map<String, dynamic> json) {
    return PendingPotResponseModel(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => PendingPotData.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data?.map((item) => item.toJson()).toList(),
    };
  }
}

class PendingPotData {
  final String? potId;
  final String? status;
  final double? amount;
  final Challenge? challenge;
  final int? completedDays;
  final double? completionPercent;
  final int? streak;
  final String? taskStatus;

  PendingPotData({
    this.potId,
    this.status,
    this.amount,
    this.challenge,
    this.completedDays,
    this.completionPercent,
    this.streak,
    this.taskStatus,
  });

  factory PendingPotData.fromJson(Map<String, dynamic> json) {
    return PendingPotData(
      potId: json['potId'] as String?,
      status: json['status'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      challenge: json['challenge'] != null
          ? Challenge.fromJson(json['challenge'])
          : null,
      completedDays: json['completedDays'] as int?,
      completionPercent: (json['completionPercent'] as num?)?.toDouble(),
      streak: json['streak'] as int?,
      taskStatus: json['taskStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'potId': potId,
      'status': status,
      'amount': amount,
      'challenge': challenge?.toJson(),
      'completedDays': completedDays,
      'completionPercent': completionPercent,
      'streak': streak,
      'taskStatus': taskStatus,
    };
  }
}

class Challenge {
  final String? title;
  final int? duration;
  final String? image;

  Challenge({
    this.title,
    this.duration,
    this.image,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      title: json['title'] as String?,
      duration: json['duration'] as int?,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'duration': duration,
      'image': image,
    };
  }
}
