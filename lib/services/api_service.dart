import 'package:dio/dio.dart';
import '../models/api_response.dart';
import '../models/hotel.dart';
import '../models/search_response.dart';
import '../utils/mock_data.dart';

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
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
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

  Future<ApiResponse<Map<String, dynamic>>> post(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      return ApiResponse.fromJson(response.data);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  // Hotel-specific API methods
  Future<List<Hotel>> getHotels() async {
    try {
      final response = await get<Map<String, dynamic>>('/hotels');
      if (response.isSuccess && response.data != null) {
        final hotelsData = response.data!['hotels'] as List<dynamic>? ?? [];
        return hotelsData.map((hotel) => Hotel.fromJson(hotel)).toList();
      }
      throw ApiException(message: response.message);
    } catch (e) {
      // Fallback to mock data for development/testing
      print('API call failed, using mock data: ${e.toString()}');
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      return MockData.getMockHotels();
    }
  }

  Future<SearchResponse> searchHotels({
    required String query,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await post('/search-hotels', data: {
        'query': query,
        'page': page,
        'limit': limit,
      });
      
      if (response.isSuccess && response.data != null) {
        return SearchResponse.fromJson(response.data!);
      }
      throw ApiException(message: response.message);
    } catch (e) {
      // Fallback to mock data for development/testing
      print('Search API call failed, using mock data: ${e.toString()}');
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      final mockResults = MockData.getSearchResults(query);
      final startIndex = (page - 1) * limit;
      final endIndex = startIndex + limit;
      final paginatedResults = mockResults.skip(startIndex).take(limit).toList();
      
      return SearchResponse(
        hotels: paginatedResults,
        currentPage: page,
        totalPages: (mockResults.length / limit).ceil(),
        totalResults: mockResults.length,
        hasMore: endIndex < mockResults.length,
      );
    }
  }
}
