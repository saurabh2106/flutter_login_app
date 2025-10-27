import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/hotel_provider.dart';
import '../models/hotel.dart';
import '../utils/constants.dart';
import '../widgets/hotel_card.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/error_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;

  const SearchResultsScreen({
    super.key,
    required this.query,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final ScrollController _scrollController = ScrollController();
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.query);
    _scrollController.addListener(_onScroll);
    _performSearch();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HotelProvider>().searchHotels(widget.query);
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      context.read<HotelProvider>().loadMoreSearchResults();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Consumer<HotelProvider>(
        builder: (context, hotelProvider, child) {
          if (hotelProvider.isLoading && hotelProvider.searchResults.isEmpty) {
            return const ShimmerList();
          }

          if (hotelProvider.error != null && hotelProvider.searchResults.isEmpty) {
            return CustomErrorWidget(
              message: hotelProvider.error!,
              onRetry: () {
                hotelProvider.clearError();
                hotelProvider.searchHotels(widget.query);
              },
            );
          }

          final results = hotelProvider.searchResults;

          if (results.isEmpty && !hotelProvider.isLoading) {
            return EmptyStateWidget(
              title: AppStrings.noHotelsFound,
              subtitle: 'No hotels found for "${widget.query}"\n${AppStrings.tryDifferentSearch}',
              icon: Icons.search_off,
              onAction: () => Navigator.of(context).pop(),
              actionText: 'Go Back',
            );
          }

          return Column(
            children: [
              _buildResultsHeader(results.length),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: results.length + (hotelProvider.hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == results.length) {
                      // Loading indicator for pagination
                      return _buildLoadingMoreIndicator(hotelProvider);
                    }

                    final hotel = results[index];
                    return HotelCard(
                      hotel: hotel,
                      onTap: () => _onHotelTap(hotel),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        AppStrings.searchResults,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      backgroundColor: AppConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () => _searchController.clear(),
                icon: const Icon(Icons.clear),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingSmall,
              ),
            ),
            onSubmitted: (query) {
              if (query.isNotEmpty && query != widget.query) {
                context.read<HotelProvider>().searchHotels(query);
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildResultsHeader(int count) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(AppConstants.radiusLarge),
          bottomRight: Radius.circular(AppConstants.radiusLarge),
        ),
      ),
      child: Text(
        'Found $count hotels for "${widget.query}"',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildLoadingMoreIndicator(HotelProvider hotelProvider) {
    if (hotelProvider.isLoadingMore) {
      return Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: const Column(
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppConstants.paddingSmall),
            Text(
              AppStrings.loadingMore,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    if (hotelProvider.error != null) {
      return Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          children: [
            Text(
              hotelProvider.error!,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            ElevatedButton(
              onPressed: () {
                hotelProvider.clearError();
                hotelProvider.loadMoreSearchResults();
              },
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      );
    }

    if (!hotelProvider.hasMore) {
      return Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: const Text(
          AppStrings.noMoreResults,
          style: TextStyle(
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return const SizedBox.shrink();
  }

  void _onHotelTap(Hotel hotel) {
    // TODO: Navigate to hotel details page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tapped on ${hotel.name}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}