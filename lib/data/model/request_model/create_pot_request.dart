import 'dart:io';

class CreatePotRequest {
  final String title;
  final String description;
  final String challengeCategory;
  final int duration;
  final int amount;
  final int minParticipants;
  final int maxParticipants;
  final String payout;
  final List<String> rules;
  final bool isPaid;
  final String? image;
  final String makeChallenge;
  final String startDate;

  CreatePotRequest({
    required this.title,
    required this.description,
    required this.challengeCategory,
    required this.duration,
    required this.amount,
    required this.minParticipants,
    required this.maxParticipants,
    required this.payout,
    required this.rules,
    required this.isPaid,
    this.image,
    required this.makeChallenge,
    required this.startDate,
  });

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if (image != null && image!.isNotEmpty) {
      files["image"] = File(image!);
    }

    return files;
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'challengeCategory': challengeCategory,
      'duration': duration.toString(),
      'amount': amount.toString(),
      'Minperticipants': minParticipants.toString(),
      'Maxperticipants': maxParticipants.toString(),
      'payout': payout,
      'rules': rules,
      'ispaid': isPaid.toString(),
      'makechallenge': makeChallenge,
      'StartDate': startDate,
    };
  }
}
