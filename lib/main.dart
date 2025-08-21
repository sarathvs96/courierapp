import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_theme.dart';
import 'services/storage_service.dart';
import 'services/tracking_service.dart';
import 'viewmodels/booking_view_model.dart';
import 'viewmodels/tracking_view_model.dart';
import 'viewmodels/theme_view_model.dart';
import 'views/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.init();

  runApp(MyApp(storage: storage));
}

class MyApp extends StatelessWidget {
  final StorageService storage;
  const MyApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(create: (_) => BookingViewModel(storage)),
        ChangeNotifierProvider(create: (_) => TrackingViewModel(TrackingService())),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeVM, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Courier App',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeVM.mode,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
