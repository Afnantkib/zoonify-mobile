import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zoonify/models/business.dart';
import 'package:zoonify/mock_data/mock_businesses.dart';

/// Provider for all businesses
final allBusinessesProvider = Provider<List<Business>>((ref) {
  return mockBusinesses;
});

/// Provider for filtered businesses based on search and category
final filteredBusinessesProvider = StateProvider<List<Business>>((ref) {
  return mockBusinesses;
});

/// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Selected category provider
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

/// Sort option provider (0 = rating, 1 = distance)
final sortOptionProvider = StateProvider<int>((ref) => 0);

/// Business search and filter logic
class BusinessSearchNotifier extends StateNotifier<List<Business>> {
  BusinessSearchNotifier() : super(mockBusinesses);

  void searchAndFilter({
    String? query,
    String? category,
    int sortBy = 0, // 0 = rating, 1 = distance
  }) {
    List<Business> results = List.from(mockBusinesses);

    // Filter by search query
    if (query != null && query.isNotEmpty) {
      results = results.where((business) {
        return business.name.toLowerCase().contains(query.toLowerCase()) ||
            business.category.toLowerCase().contains(query.toLowerCase()) ||
            business.description.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }

    // Filter by category
    if (category != null && category.isNotEmpty) {
      results = results.where((business) {
        return business.category == category;
      }).toList();
    }

    // Sort results
    if (sortBy == 0) {
      // Sort by rating (highest first)
      results.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      // Sort by distance (nearest first)
      results.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    }

    state = results;
  }

  void reset() {
    state = mockBusinesses;
  }
}

/// Provider for business search
final businessSearchProvider =
    StateNotifierProvider<BusinessSearchNotifier, List<Business>>((ref) {
  return BusinessSearchNotifier();
});

/// Get business by ID
final businessByIdProvider = Provider.family<Business?, String>((ref, id) {
  final businesses = ref.watch(allBusinessesProvider);
  try {
    return businesses.firstWhere((b) => b.id == id);
  } catch (e) {
    return null;
  }
});
