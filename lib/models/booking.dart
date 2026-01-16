/// Booking model for user appointments
class Booking {
  final String id;
  final String businessId;
  final String businessName;
  final String service;
  final DateTime date;
  final String timeSlot;

  const Booking({
    required this.id,
    required this.businessId,
    required this.businessName,
    required this.service,
    required this.date,
    required this.timeSlot,
  });

  Booking copyWith({
    String? id,
    String? businessId,
    String? businessName,
    String? service,
    DateTime? date,
    String? timeSlot,
  }) {
    return Booking(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      businessName: businessName ?? this.businessName,
      service: service ?? this.service,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
    );
  }
}
