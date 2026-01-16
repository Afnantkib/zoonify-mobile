import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/booking.dart';

/// Bookings state notifier
class BookingsNotifier extends StateNotifier<List<Booking>> {
  BookingsNotifier() : super([]);

  void addBooking(Booking booking) {
    state = [...state, booking];
  }

  void removeBooking(String bookingId) {
    state = state.where((b) => b.id != bookingId).toList();
  }

  List<Booking> getBookingsByBusinessId(String businessId) {
    return state.where((b) => b.businessId == businessId).toList();
  }
}

/// Provider for bookings
final bookingsProvider =
    StateNotifierProvider<BookingsNotifier, List<Booking>>((ref) {
  return BookingsNotifier();
});
