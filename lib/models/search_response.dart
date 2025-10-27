import 'hotel.dart';

class SearchResponse {
  final List<Hotel> hotels;
  final int currentPage;
  final int totalPages;
  final int totalResults;
  final bool hasMore;

  SearchResponse({
    required this.hotels,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
    required this.hasMore,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    final hotelsData = json['hotels'] as List<dynamic>? ?? [];
    final hotels = hotelsData.map((hotel) => Hotel.fromJson(hotel)).toList();

    return SearchResponse(
      hotels: hotels,
      currentPage: json['currentPage']?.toInt() ?? 1,
      totalPages: json['totalPages']?.toInt() ?? 1,
      totalResults: json['totalResults']?.toInt() ?? 0,
      hasMore: json['hasMore'] ?? false,
    );
  }
}