import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Favorites state notifier
class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super({});

  void toggle(String businessId) {
    if (state.contains(businessId)) {
      state = {...state}..remove(businessId);
    } else {
      state = {...state, businessId};
    }
  }

  bool isFavorite(String businessId) {
    return state.contains(businessId);
  }
}

/// Provider for favorites
final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier();
});

/// Check if a business is favorited
final isBusinessFavoriteProvider =
    Provider.family<bool, String>((ref, businessId) {
  final favorites = ref.watch(favoritesProvider);
  return favorites.contains(businessId);
});
