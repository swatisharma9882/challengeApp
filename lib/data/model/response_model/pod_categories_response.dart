class PodCategoriesResponse {
  final int statusCode;
  final bool status;
  final String message;
  final List<PodCategoriesData> data;

  PodCategoriesResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory PodCategoriesResponse.fromJson(Map<String, dynamic> json) {
    return PodCategoriesResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => PodCategoriesData.fromJson(item))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }
}

class PodCategoriesData {
  final String id;
  final String content;

  PodCategoriesData({
    required this.id,
    required this.content,
  });

  factory PodCategoriesData.fromJson(Map<String, dynamic> json) {
    return PodCategoriesData(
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
