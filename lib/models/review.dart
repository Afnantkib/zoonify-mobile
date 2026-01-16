/// Review model for business reviews
class Review {
  final String username;
  final double rating;
  final String comment;

  const Review({
    required this.username,
    required this.rating,
    required this.comment,
  });
}
