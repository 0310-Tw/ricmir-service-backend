import 'package:flutter/material.dart';
import '../models/service_item.dart';
import '../services/api_service.dart';

class CreateBookingScreen extends StatefulWidget {
  final ServiceItem service;

  const CreateBookingScreen({super.key, required this.service});

  @override
  State<CreateBookingScreen> createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  final ApiService api = ApiService();
  final TextEditingController notesController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isSubmitting = false;

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  String _formatTime(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m:00';
  }

  Future<void> _submit() async {
    if (selectedDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select date and time')),
      );
      return;
    }

    setState(() => isSubmitting = true);

    try {
      await api.createBooking(
        serviceId: widget.service.id,
        bookingDate: _formatDate(selectedDate!),
        bookingTime: _formatTime(selectedTime!),
        notes: notesController.text.trim().isEmpty ? null : notesController.text.trim(),
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              service.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(service.description),
            const SizedBox(height: 8),
            Text('Price: \$${service.price.toStringAsFixed(2)}'),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );

                if (date != null) {
                  setState(() => selectedDate = date);
                }
              },
              child: Text(
                selectedDate == null
                    ? 'Select Date'
                    : 'Date: ${_formatDate(selectedDate!)}',
              ),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (time != null) {
                  setState(() => selectedTime = time);
                }
              },
              child: Text(
                selectedTime == null
                    ? 'Select Time'
                    : 'Time: ${_formatTime(selectedTime!)}',
              ),
            ),

            const SizedBox(height: 16),
            TextField(
              controller: notesController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Optional Notes',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isSubmitting ? null : _submit,
              child: isSubmitting
                  ? const CircularProgressIndicator()
                  : const Text('Submit Booking'),
            ),
          ],
        ),
      ),
    );
  }
}