// ─────────────────────────────────────────────────────
// أضف هذه الـ Routes في ملف main.dart الخاص بك
// ─────────────────────────────────────────────────────
//
// import 'screens/provider/provider_home_screen.dart';
// import 'screens/provider/provider_bookings_screen.dart';
// import 'screens/provider/provider_current_order_screen.dart';
// import 'screens/provider/provider_other_screens.dart';
//
// routes: {
//   '/provider/home':          (_) => const ProviderHomeScreen(),
//   '/provider/bookings':      (_) => const ProviderBookingsScreen(),
//   '/provider/current-order': (_) => const ProviderCurrentOrderScreen(),
//   '/provider/tracking':      (_) => const ProviderLiveTrackingScreen(),
//   '/provider/earnings':      (_) => const ProviderEarningsScreen(),
//   '/provider/account':       (_) => const ProviderAccountScreen(),
// }
//
// ─────────────────────────────────────────────────────
// هيكل ملفات المزود
// ─────────────────────────────────────────────────────
//
// lib/screens/provider/
// ├── provider_home_screen.dart          ← Home Dashboard
// ├── provider_bookings_screen.dart      ← Bookings (Upcoming + Past)
// ├── provider_current_order_screen.dart ← Current Order + Photos + Checklist
// └── provider_other_screens.dart        ← Live Tracking + Earnings + Account
//
// ─────────────────────────────────────────────────────
// ملاحظات
// ─────────────────────────────────────────────────────
//
// - جميع الشاشات تستخدم AppColors و AppTextStyles من app_theme.dart
// - الـ RTL مفعّل من main.dart
// - البطارية في Live Tracking تتغير لونها:
//     > 50% → أخضر
//     20-50% → برتقالي
//     < 20% → أحمر
// - الـ Slide Button جاهز للـ GestureDetector لإضافة منطق السلايد
// - صور الـ Checkpoint قابلة للتفاعل (tap للتبديل)
// - الـ Checklist قابل للتفاعل (tap للتأشير)
