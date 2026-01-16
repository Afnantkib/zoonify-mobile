import 'package:flutter/material.dart';

/// Rating display widget with stars
class RatingDisplay extends StatelessWidget {
  final double rating;
  final int reviewsCount;
  final double size;
  final bool showCount;

  const RatingDisplay({
    super.key,
    required this.rating,
    this.reviewsCount = 0,
    this.size = 16.0,
    this.showCount = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.star,
          size: size,
          color: Colors.amber,
        ),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: size - 2,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (showCount && reviewsCount > 0) ...[
          const SizedBox(width: 4),
          Text(
            '($reviewsCount)',
            style: TextStyle(
              fontSize: size - 4,
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    );
  }
}
