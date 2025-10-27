class ApiResponse<T> {
  final bool status;
  final String message;
  final int responseCode;
  final T? data;

  ApiResponse({
    required this.status,
    required this.message,
    required this.responseCode,
    this.data,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      responseCode: json['responseCode'] ?? 0,
      data: json['data'],
    );
  }

  bool get isSuccess => status && responseCode >= 200 && responseCode < 300;
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  @override
  String toString() => 'ApiException: $message';
}
