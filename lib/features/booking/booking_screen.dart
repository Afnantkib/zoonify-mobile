import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../home/providers/business_provider.dart';
import 'providers/booking_provider.dart';
import '../../models/booking.dart';
import '../../utils/constants.dart';

/// Booking screen for appointment scheduling
class BookingScreen extends ConsumerStatefulWidget {
  final String businessId;

  const BookingScreen({
    super.key,
    required this.businessId,
  });

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  String? _selectedService;
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final business = ref.watch(businessByIdProvider(widget.businessId));

    if (business == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Business not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep == 0 && _selectedService != null) {
            setState(() => _currentStep = 1);
          } else if (_currentStep == 1 && _selectedDate != null) {
            setState(() => _currentStep = 2);
          } else if (_currentStep == 2 && _selectedTimeSlot != null) {
            _confirmBooking(context, business.name);
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep--);
          } else {
            context.pop();
          }
        },
        controlsBuilder: (context, details) {
          final canContinue = _currentStep == 0
              ? _selectedService != null
              : _currentStep == 1
                  ? _selectedDate != null
                  : _selectedTimeSlot != null;

          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                FilledButton(
                  onPressed: canContinue ? details.onStepContinue : null,
                  child: Text(
                    _currentStep == 2 ? 'Confirm Booking' : 'Continue',
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: details.onStepCancel,
                  child: Text(_currentStep == 0 ? 'Cancel' : 'Back'),
                ),
              ],
            ),
          );
        },
        steps: [
          // Step 1: Select Service
          Step(
            title: const Text('Select Service'),
            content: Column(
              children: business.services.map((service) {
                return RadioListTile<String>(
                  title: Text(service),
                  value: service,
                  groupValue: _selectedService,
                  onChanged: (value) {
                    setState(() {
                      _selectedService = value;
                    });
                  },
                );
              }).toList(),
            ),
            isActive: _currentStep >= 0,
            state: _selectedService != null
                ? StepState.complete
                : StepState.indexed,
          ),

          // Step 2: Select Date
          Step(
            title: const Text('Select Date'),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_selectedDate != null)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today),
                      title: Text(
                        DateFormat('EEEE, MMMM d, y').format(_selectedDate!),
                      ),
                      trailing: TextButton(
                        onPressed: () => _pickDate(context),
                        child: const Text('Change'),
                      ),
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDate(context),
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Pick a Date'),
                    ),
                  ),
              ],
            ),
            isActive: _currentStep >= 1,
            state:
                _selectedDate != null ? StepState.complete : StepState.indexed,
          ),

          // Step 3: Select Time Slot
          Step(
            title: const Text('Select Time'),
            content: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AppConstants.timeSlots.map((slot) {
                final isSelected = _selectedTimeSlot == slot;
                return ChoiceChip(
                  label: Text(slot),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedTimeSlot = selected ? slot : null;
                    });
                  },
                );
              }).toList(),
            ),
            isActive: _currentStep >= 2,
            state: _selectedTimeSlot != null
                ? StepState.complete
                : StepState.indexed,
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  void _confirmBooking(BuildContext context, String businessName) {
    // Create booking
    final booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      businessId: widget.businessId,
      businessName: businessName,
      service: _selectedService!,
      date: _selectedDate!,
      timeSlot: _selectedTimeSlot!,
    );

    // Add to bookings
    ref.read(bookingsProvider.notifier).addBooking(booking);

    // Show confirmation dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 64,
        ),
        title: const Text('Booking Confirmed!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Business: $businessName'),
            Text('Service: ${_selectedService}'),
            Text('Date: ${DateFormat('MMM d, y').format(_selectedDate!)}'),
            Text('Time: ${_selectedTimeSlot}'),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              context.go('/'); // Go to home
              // Navigate to bookings tab
              // This will be handled by the bottom nav
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
