/// Business model representing a local service provider
class Business {
  final String id;
  final String name;
  final String category;
  final double rating;
  final int reviewsCount;
  final double distanceKm;
  final bool isVerified;
  final String imageUrl;
  final String phone;
  final String description;
  final List<String> services;
  final String openingHours;

  const Business({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.reviewsCount,
    required this.distanceKm,
    required this.isVerified,
    required this.imageUrl,
    required this.phone,
    required this.description,
    required this.services,
    required this.openingHours,
  });

  Business copyWith({
    String? id,
    String? name,
    String? category,
    double? rating,
    int? reviewsCount,
    double? distanceKm,
    bool? isVerified,
    String? imageUrl,
    String? phone,
    String? description,
    List<String>? services,
    String? openingHours,
  }) {
    return Business(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      distanceKm: distanceKm ?? this.distanceKm,
      isVerified: isVerified ?? this.isVerified,
      imageUrl: imageUrl ?? this.imageUrl,
      phone: phone ?? this.phone,
      description: description ?? this.description,
      services: services ?? this.services,
      openingHours: openingHours ?? this.openingHours,
    );
  }
}
