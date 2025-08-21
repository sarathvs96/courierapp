import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../viewmodels/booking_view_model.dart';
import '../widgets/booking_card.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final df = DateFormat('yMMMd jm');

  Future<void> _pickDateTime(BookingViewModel vm) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      initialDate: now,
    );
    if (date == null) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time == null) return;
    vm.pickupDateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BookingViewModel>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Disable default back button
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).colorScheme.onSurface,
              size: 18,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Book Courier'),
        centerTitle: true,
      ),
      body: Form(
        key: vm.formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _sectionTitle(context, 'Sender Details'),
              _customTextField(
                label: 'Sender Name',
                validator: vm.validateRequired,
                onSaved: (v) => vm.senderName = v!.trim(),
              ),
              _customTextField(
                label: 'Sender Phone',
                keyboardType: TextInputType.phone,
                validator: vm.validatePhone,
                onSaved: (v) => vm.senderPhone = v!.trim(),
              ),
              _customTextField(
                label: 'Sender Address',
                maxLines: 2,
                validator: vm.validateRequired,
                onSaved: (v) => vm.senderAddress = v!.trim(),
              ),
              const SizedBox(height: 16),
              _sectionTitle(context, 'Receiver Details'),
              _customTextField(
                label: 'Receiver Name',
                validator: vm.validateRequired,
                onSaved: (v) => vm.receiverName = v!.trim(),
              ),
              _customTextField(
                label: 'Receiver Phone',
                keyboardType: TextInputType.phone,
                validator: vm.validatePhone,
                onSaved: (v) => vm.receiverPhone = v!.trim(),
              ),
              _customTextField(
                label: 'Receiver Address',
                maxLines: 2,
                validator: vm.validateRequired,
                onSaved: (v) => vm.receiverAddress = v!.trim(),
              ),
              const SizedBox(height: 16),
              _sectionTitle(context, 'Package'),
              _customTextField(
                label: 'Package Weight (kg)',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: vm.validateWeight,
                onSaved: (v) => vm.weightKg = double.parse(v!.trim()),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(vm.pickupDateTime == null
                        ? 'Pickup Date & Time: Not set'
                        : 'Pickup: ${df.format(vm.pickupDateTime!)}'),
                  ),
                  TextButton.icon(
                    onPressed: () => _pickDateTime(vm),
                    icon: const Icon(Icons.event),
                    label: const Text('Select'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Price Estimation: ₹ ${vm.price.toStringAsFixed(2)}'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    final booking = await vm.submit(context);
                    if (booking == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please complete all fields and pick a date/time')),
                      );
                      return;
                    }
                    showDialog(
                      context: context,
                      builder: (ctx) => Dialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        elevation: 12,
                        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: colorScheme.surface,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Icon or Animation
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.check_circle, color: colorScheme.primary, size: 50),
                              ),
                              const SizedBox(height: 16),

                              // Title
                              Text(
                                'Booking Confirmed',
                                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),

                              // Booking Details
                              SingleChildScrollView(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 10),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceVariant,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: BookingCard(booking: booking),
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Action Buttons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                    ),
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Close'),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: colorScheme.primary,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      Navigator.pop(context);
                                    },
                                    child: Text('Done', style: TextStyle(color: colorScheme.onPrimary)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Submit Booking'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0, top: 12),
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _customTextField({
    required String label,
    String? Function(String?)? validator,
    void Function(String?)? onSaved,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        validator: validator,
        onSaved: onSaved,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: theme.colorScheme.surfaceVariant,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
