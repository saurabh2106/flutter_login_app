import '../models/hotel.dart';

class MockData {
  static List<Hotel> getMockHotels() {
    return [
      Hotel(
        id: '1',
        name: 'Grand Plaza Hotel',
        city: 'Mumbai',
        state: 'Maharashtra',
        country: 'India',
        image: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
        images: [
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400',
        ],
        rating: 4.5,
        price: 5000,
        currency: 'INR',
        amenities: ['WiFi', 'Pool', 'Parking', 'Restaurant'],
      ),
      Hotel(
        id: '2',
        name: 'Sea View Resort',
        city: 'Goa',
        state: 'Goa',
        country: 'India',
        image: 'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=400',
        images: [
          'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=400',
          'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=400',
        ],
        rating: 4.8,
        price: 7500,
        currency: 'INR',
        amenities: ['WiFi', 'Beach Access', 'Spa', 'Restaurant', 'Bar'],
      ),
      Hotel(
        id: '3',
        name: 'Mountain View Lodge',
        city: 'Manali',
        state: 'Himachal Pradesh',
        country: 'India',
        image: 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=400',
        images: [
          'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=400',
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=400',
        ],
        rating: 4.2,
        price: 3500,
        currency: 'INR',
        amenities: ['WiFi', 'Mountain View', 'Fireplace', 'Restaurant'],
      ),
      Hotel(
        id: '4',
        name: 'City Center Hotel',
        city: 'Delhi',
        state: 'Delhi',
        country: 'India',
        image: 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=400',
        images: [
          'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=400',
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=400',
        ],
        rating: 4.0,
        price: 4500,
        currency: 'INR',
        amenities: ['WiFi', 'Business Center', 'Gym', 'Restaurant'],
      ),
      Hotel(
        id: '5',
        name: 'Heritage Palace',
        city: 'Jaipur',
        state: 'Rajasthan',
        country: 'India',
        image: 'https://images.unsplash.com/photo-1596436889106-be35e843f974?w=400',
        images: [
          'https://images.unsplash.com/photo-1596436889106-be35e843f974?w=400',
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400',
        ],
        rating: 4.7,
        price: 8000,
        currency: 'INR',
        amenities: ['WiFi', 'Heritage Architecture', 'Spa', 'Restaurant', 'Pool'],
      ),
    ];
  }

  static List<Hotel> getSearchResults(String query) {
    final allHotels = getMockHotels();
    final lowercaseQuery = query.toLowerCase();
    
    return allHotels.where((hotel) {
      return hotel.name.toLowerCase().contains(lowercaseQuery) ||
             hotel.city.toLowerCase().contains(lowercaseQuery) ||
             hotel.state.toLowerCase().contains(lowercaseQuery) ||
             hotel.country.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}