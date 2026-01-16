import '../models/review.dart';

/// Mock reviews organized by business ID
final Map<String, List<Review>> mockReviews = {
  '1': [
    Review(
      username: 'John D.',
      rating: 5.0,
      comment: 'Excellent service! Fixed my leaking pipe in no time. Highly recommended!',
    ),
    Review(
      username: 'Sarah M.',
      rating: 4.5,
      comment: 'Professional and quick. Very satisfied with the work.',
    ),
    Review(
      username: 'Mike R.',
      rating: 5.0,
      comment: 'Available 24/7 and very reliable. Great plumbers!',
    ),
  ],
  '3': [
    Review(
      username: 'Lisa K.',
      rating: 5.0,
      comment: 'Best electrician in town! Very knowledgeable and efficient.',
    ),
    Review(
      username: 'Tom H.',
      rating: 4.8,
      comment: 'Fixed all my electrical issues and explained everything clearly.',
    ),
    Review(
      username: 'Emma W.',
      rating: 5.0,
      comment: 'Professional service at reasonable prices. Will use again!',
    ),
  ],
  '5': [
    Review(
      username: 'Robert P.',
      rating: 5.0,
      comment: 'Dr. Smith is amazing! Very thorough and caring.',
    ),
    Review(
      username: 'Jennifer L.',
      rating: 4.8,
      comment: 'Clean facility with friendly staff. Great doctors.',
    ),
    Review(
      username: 'David S.',
      rating: 5.0,
      comment: 'Best clinic in the area. Short wait times and excellent care.',
    ),
    Review(
      username: 'Maria G.',
      rating: 4.9,
      comment: 'Highly recommend for family healthcare needs.',
    ),
  ],
  '7': [
    Review(
      username: 'Alex T.',
      rating: 4.5,
      comment: 'Amazing food and great ambiance. Perfect for special occasions.',
    ),
    Review(
      username: 'Rachel B.',
      rating: 5.0,
      comment: 'Best restaurant experience! The pasta was incredible.',
    ),
    Review(
      username: 'Chris N.',
      rating: 4.7,
      comment: 'Excellent service and delicious food. A bit pricey but worth it.',
    ),
  ],
  '10': [
    Review(
      username: 'Sophie A.',
      rating: 5.0,
      comment: 'Love this salon! My stylist is amazing and very talented.',
    ),
    Review(
      username: 'Nina F.',
      rating: 4.8,
      comment: 'Great haircut and friendly atmosphere. Will come back!',
    ),
    Review(
      username: 'Olivia R.',
      rating: 4.7,
      comment: 'Professional service and beautiful results every time.',
    ),
  ],
  '12': [
    Review(
      username: 'James C.',
      rating: 4.6,
      comment: 'Honest mechanics who do quality work. Fair pricing too.',
    ),
    Review(
      username: 'Kevin M.',
      rating: 4.5,
      comment: 'Fixed my car quickly and explained everything clearly.',
    ),
    Review(
      username: 'Brian W.',
      rating: 4.7,
      comment: 'Trustworthy garage with skilled mechanics. Highly recommend!',
    ),
  ],
  '14': [
    Review(
      username: 'Michael K.',
      rating: 5.0,
      comment: 'Excellent service for luxury cars. They know what they\'re doing!',
    ),
    Review(
      username: 'Andrew L.',
      rating: 4.9,
      comment: 'Best mechanics for high-end vehicles. Premium service!',
    ),
    Review(
      username: 'Daniel P.',
      rating: 4.8,
      comment: 'Great attention to detail. My car runs like new!',
    ),
  ],
  '16': [
    Review(
      username: 'Mark J.',
      rating: 5.0,
      comment: 'Perfect haircut every time! Best barber shop in the area.',
    ),
    Review(
      username: 'Ryan S.',
      rating: 4.9,
      comment: 'Classic style and modern cuts. Great barbers!',
    ),
    Review(
      username: 'Tyler B.',
      rating: 5.0,
      comment: 'Been coming here for years. Never disappointed!',
    ),
  ],
};

/// Get reviews for a specific business
List<Review> getReviewsForBusiness(String businessId) {
  return mockReviews[businessId] ?? [
    Review(
      username: 'Anonymous User',
      rating: 4.0,
      comment: 'Good service overall.',
    ),
  ];
}
