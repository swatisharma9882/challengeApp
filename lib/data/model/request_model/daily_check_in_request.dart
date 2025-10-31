import 'dart:io';

class DailyCheckInRequest {
  final String potId;
  final String? post;
  final String? text;

  DailyCheckInRequest({
    required this.potId,
    this.post,
    this.text,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'potId': potId,
    };

    if (text != null && text!.isNotEmpty) {
      data['text'] = text;
    }

    return data;
  }

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if (post != null && post!.isNotEmpty) {
      files["post"] = File(post!);
    }

    return files;
  }
}
