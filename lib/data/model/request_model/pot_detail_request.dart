class PotDetailRequestModel {
  final String potId;

  PotDetailRequestModel({required this.potId});

  Map<String, dynamic> toJson() {
    return {
      'potId': potId,
    };
  }
}