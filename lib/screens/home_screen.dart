import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animations/animations.dart';
import '../providers/auth_provider.dart';
import '../providers/hotel_provider.dart';
import '../models/hotel.dart';
import '../utils/constants.dart';
import '../utils/debouncer.dart';
import '../widgets/hotel_card.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/error_widget.dart';
import 'search_results_screen.dart';
import 'auth_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: AppConstants.debounceDuration.inMilliseconds);
  List<Hotel> _filteredHotels = [];

  @override
  void initState() {
    super.initState();
    _loadHotels();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _loadHotels() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HotelProvider>().fetchHotels();
    });
  }

  void _onSearchChanged() {
    _debouncer.run(() {
      final query = _searchController.text;
      final hotelProvider = context.read<HotelProvider>();
      
      setState(() {
        _filteredHotels = hotelProvider.filterHotels(query);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<HotelProvider>().fetchHotels();
        },
        child: Consumer<HotelProvider>(
          builder: (context, hotelProvider, child) {
            if (hotelProvider.isLoading) {
              return const ShimmerList();
            }

            if (hotelProvider.error != null) {
              return CustomErrorWidget(
                message: hotelProvider.error!,
                onRetry: () {
                  hotelProvider.clearError();
                  hotelProvider.fetchHotels();
                },
              );
            }

            final hotels = _searchController.text.isEmpty 
                ? hotelProvider.hotels 
                : _filteredHotels;

            if (hotels.isEmpty) {
              return EmptyStateWidget(
                title: AppStrings.noHotelsFound,
                subtitle: _searchController.text.isEmpty 
                    ? 'Pull to refresh and load hotels'
                    : AppStrings.tryDifferentSearch,
                icon: Icons.hotel_outlined,
                onAction: _searchController.text.isEmpty 
                    ? () => hotelProvider.fetchHotels()
                    : null,
                actionText: _searchController.text.isEmpty ? AppStrings.retry : null,
              );
            }

            return Column(
              children: [
                _buildSearchSection(),
                Expanded(
                  child: ListView.builder(
                    itemCount: hotels.length,
                    itemBuilder: (context, index) {
                      final hotel = hotels[index];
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
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        AppConstants.appName,
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: AppConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      actions: [
        Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            if (authProvider.user != null) {
              return PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'logout') {
                    _showLogoutDialog();
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout),
                        SizedBox(width: 8),
                        Text('Logout'),
                      ],
                    ),
                  ),
                ],
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundImage: authProvider.user!.photoUrl != null
                        ? NetworkImage(authProvider.user!.photoUrl!)
                        : null,
                    child: authProvider.user!.photoUrl == null
                        ? Text(authProvider.user!.name.isNotEmpty 
                            ? authProvider.user!.name[0].toUpperCase()
                            : 'U')
                        : null,
                  ),
                ),
              );
            }
            return IconButton(
              onPressed: () => _navigateToAuth(),
              icon: const Icon(Icons.login),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(AppConstants.radiusLarge),
          bottomRight: Radius.circular(AppConstants.radiusLarge),
        ),
      ),
      child: Column(
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppStrings.searchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _filteredHotels = [];
                          });
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingMedium,
                  vertical: AppConstants.paddingMedium,
                ),
              ),
              onSubmitted: (query) {
                if (query.isNotEmpty) {
                  _navigateToSearchResults(query);
                }
              },
            ),
          ),
        ],
      ),
    );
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

  void _navigateToSearchResults(String query) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            SearchResultsScreen(query: query),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeThroughTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            child: child,
          );
        },
      ),
    );
  }

  void _navigateToAuth() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const AuthScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeThroughTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            child: child,
          );
        },
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<AuthProvider>().signOut();
              _navigateToAuth();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}