class Hotel {
  final String id;
  final String name;
  final String city;
  final String state;
  final String country;
  final String? image;
  final List<String> images;
  final double? rating;
  final double price;
  final String currency;
  final List<String> amenities;

  Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.state,
    required this.country,
    this.image,
    required this.images,
    this.rating,
    required this.price,
    required this.currency,
    required this.amenities,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      image: json['image']?.toString(),
      images: List<String>.from(json['images'] ?? []),
      rating: json['rating']?.toDouble(),
      price: json['price']?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? 'INR',
      amenities: List<String>.from(json['amenities'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'state': state,
      'country': country,
      'image': image,
      'images': images,
      'rating': rating,
      'price': price,
      'currency': currency,
      'amenities': amenities,
    };
  }

  String get location => '$city, $state, $country';
  
  String get displayImage => image ?? (images.isNotEmpty ? images.first : '');
}