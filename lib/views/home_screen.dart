import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/booking_view_model.dart';
import '../widgets/booking_card.dart';
import 'booking_screen.dart';
import 'tracking_screen.dart';
import '../viewmodels/theme_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingViewModel>().getRecentBookings();
    final themeVM = context.watch<ThemeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1E1E1E), const Color(0xFF2C2C2C)]
                : [const Color(0xFF6A11CB), const Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Courier Dashboard',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.white,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Toggle Theme',
                      onPressed: () => themeVM.toggle(),
                      icon: Icon(Icons.brightness_6_outlined,
                          color: isDark ? Colors.white : Colors.white),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF121212) : Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: ListView(
                    children: [
                      // Navigation Buttons
                      Row(
                        children: [
                          Expanded(
                            child: _GradientCard(
                              title: 'Book Courier',
                              icon: Icons.local_shipping_outlined,
                              gradientColors: isDark
                                  ? [Colors.blueGrey.shade700, Colors.blueGrey.shade500]
                                  : [Colors.deepPurple, Colors.purpleAccent],
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const BookingScreen()),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _GradientCard(
                              title: 'Track Shipment',
                              icon: Icons.search,
                              gradientColors: isDark
                                  ? [Colors.blueGrey.shade700, Colors.blueGrey.shade500]
                                  : [Colors.blue, Colors.lightBlueAccent],
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const TrackingScreen()),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),
                      Text(
                        'Recent Bookings',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),

                      if (bookings.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'No bookings yet.\nCreate one from Book Courier.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: isDark ? Colors.grey.shade400 : Colors.grey,
                                  fontSize: 16),
                            ),
                          ),
                        )
                      else
                        Column(
                          children: bookings
                              .map(
                                (b) => Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF1F1F1F) : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: isDark
                                    ? []
                                    : [
                                  BoxShadow(
                                    color: Colors.grey.shade300,
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: BookingCard(booking: b),
                            ),
                          )
                              .toList(),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _GradientCard({
    required this.title,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradientColors),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
