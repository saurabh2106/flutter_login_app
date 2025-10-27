import 'package:dio/dio.dart';
import 'package:flutter_login_app/api_response.dart';

class ApiService {
  final Dio _dio;
  static const String baseUrl = 'https://api.mytravaly.com/public/v1';
  static const String authToken = '71523fdd8d26f585315b4233e39d9263';

  ApiService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          headers: {
            'Authorization': 'Bearer $authToken',
            'Content-Type': 'application/json',
          },
          connectTimeout: Duration(seconds: 10),
          receiveTimeout: Duration(seconds: 10),
        ),
      );

  Future<ApiResponse<T>> get<T>(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      return ApiResponse.fromJson(response.data);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
