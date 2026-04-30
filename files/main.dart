import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/services_screen.dart';
import 'screens/booking_details_screen.dart';
import 'screens/branches_screen.dart';
import 'screens/gift_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/vehicles_screen.dart';
import 'screens/bookings_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/package_and_location_screens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  runApp(const BreezeApp());
}

class BreezeApp extends StatelessWidget {
  const BreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Breeze — بريز',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      locale: const Locale('ar'),
      builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/services': (_) => const ServicesScreen(),
        '/booking': (_) => const BookingDetailsScreen(),
        '/branches': (_) => const BranchesScreen(),
        '/gift': (_) => const GiftScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/vehicles': (_) => const VehiclesScreen(),
        '/bookings': (_) => const BookingsScreen(),
        '/wallet': (_) => const WalletScreen(),
        '/package': (_) => const PackageDetailsScreen(),
        '/location': (_) => const LocationPermissionScreen(),
      },
    );
  }
}
