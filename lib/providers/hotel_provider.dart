import 'package:flutter/foundation.dart';
import '../models/hotel.dart';
import '../services/api_service.dart';

class HotelProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Hotel> _hotels = [];
  List<Hotel> _searchResults = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  String _searchQuery = '';
  int _currentPage = 1;
  bool _hasMore = true;

  // Getters
  List<Hotel> get hotels => _hotels;
  List<Hotel> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  bool get hasMore => _hasMore;

  // Fetch all hotels
  Future<void> fetchHotels() async {
    _setLoading(true);
    _error = null;

    try {
      _hotels = await _apiService.getHotels();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Search hotels
  Future<void> searchHotels(String query, {bool isNewSearch = true}) async {
    if (isNewSearch) {
      _searchQuery = query;
      _currentPage = 1;
      _hasMore = true;
      _searchResults.clear();
      _setLoading(true);
    } else {
      _setLoadingMore(true);
    }

    _error = null;

    try {
      final response = await _apiService.searchHotels(
        query: query,
        page: _currentPage,
        limit: 20,
      );

      if (isNewSearch) {
        _searchResults = response.hotels;
      } else {
        _searchResults.addAll(response.hotels);
      }

      _hasMore = response.hasMore;
      _currentPage++;
    } catch (e) {
      _error = e.toString();
    } finally {
      if (isNewSearch) {
        _setLoading(false);
      } else {
        _setLoadingMore(false);
      }
    }
  }

  // Load more search results
  Future<void> loadMoreSearchResults() async {
    if (!_hasMore || _isLoadingMore || _searchQuery.isEmpty) return;

    await searchHotels(_searchQuery, isNewSearch: false);
  }

  // Filter hotels locally (for home page search)
  List<Hotel> filterHotels(String query) {
    if (query.isEmpty) return _hotels;

    final lowercaseQuery = query.toLowerCase();
    return _hotels.where((hotel) {
      return hotel.name.toLowerCase().contains(lowercaseQuery) ||
          hotel.city.toLowerCase().contains(lowercaseQuery) ||
          hotel.state.toLowerCase().contains(lowercaseQuery) ||
          hotel.country.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  // Clear search results
  void clearSearchResults() {
    _searchResults.clear();
    _searchQuery = '';
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setLoadingMore(bool loading) {
    _isLoadingMore = loading;
    notifyListeners();
  }
}
