import 'package:flutter/material.dart';
import '../models/booking.dart';
import 'package:intl/intl.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;
  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('yMMMd jm');
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
        ],
        border: Border.all(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Tracking: ${booking.trackingNumber}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.blueGrey[700] : Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '₹ ${booking.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.blue.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Icon(Icons.person, size: 18, color: isDark ? Colors.tealAccent : Colors.teal),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Sender: ${booking.senderName} (${booking.senderPhone})',
                    style: theme.textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white70 : Colors.black87),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.person_outline, size: 18, color: isDark ? Colors.orangeAccent : Colors.orange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'To: ${booking.receiverName} (${booking.receiverPhone})',
                    style: theme.textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white70 : Colors.black87),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.scale, size: 18, color: isDark ? Colors.purpleAccent : Colors.purple),
                const SizedBox(width: 8),
                Text(
                  '${booking.weightKg.toStringAsFixed(2)} kg',
                  style: theme.textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white70 : Colors.black87),
                ),
                const SizedBox(width: 20),
                Icon(Icons.calendar_today, size: 18, color: isDark ? Colors.lightBlueAccent : Colors.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    df.format(booking.pickupDateTime),
                    style: theme.textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white70 : Colors.black87),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on, size: 18, color: isDark ? Colors.greenAccent : Colors.green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'From: ${booking.senderAddress}',
                    style: theme.textTheme.bodySmall?.copyWith(color: isDark ? Colors.white60 : Colors.black54),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.flag, size: 18, color: isDark ? Colors.redAccent : Colors.red),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'To: ${booking.receiverAddress}',
                    style: theme.textTheme.bodySmall?.copyWith(color: isDark ? Colors.white60 : Colors.black54),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
