# BREEZE — بريز 💜
## Flutter App · All 11 Screens

---

## 📁 هيكل المشروع

```
breeze/
├── lib/
│   ├── main.dart                          ← نقطة الدخول + Routes
│   ├── theme/
│   │   └── app_theme.dart                 ← الألوان + الثيم
│   ├── widgets/
│   │   └── shared_widgets.dart            ← مكونات مشتركة
│   └── screens/
│       ├── home_screen.dart               ← 1. الرئيسية
│       ├── services_screen.dart           ← 2. الخدمات
│       ├── booking_details_screen.dart    ← 3. تفاصيل الحجز
│       ├── branches_screen.dart           ← 4. مغاسلنا
│       ├── gift_screen.dart               ← 5. الهدية
│       ├── profile_screen.dart            ← 6. حسابي
│       ├── vehicles_screen.dart           ← 7. سياراتي
│       ├── bookings_screen.dart           ← 8. حجوزاتي
│       ├── wallet_screen.dart             ← 9. المحفظة
│       └── package_and_location_screens.dart ← 10. تفاصيل الباقة + 11. الموقع
└── pubspec.yaml
```

---

## 🎨 الألوان (AppColors)

| الاسم | HEX |
|-------|-----|
| purple | #72338E |
| purpleMid | #8B3DAA |
| purpleLight | #AA6AC4 |
| purpleBg | #F5EDF9 |
| orange | #FFA300 |
| orangeDark | #E69200 |

---

## 📱 الشاشات

| # | الشاشة | Route | الملف |
|---|--------|-------|-------|
| 1 | الرئيسية | `/` | `home_screen.dart` |
| 2 | الخدمات | `/services` | `services_screen.dart` |
| 3 | تفاصيل الحجز | `/booking` | `booking_details_screen.dart` |
| 4 | مغاسلنا | `/branches` | `branches_screen.dart` |
| 5 | الهدية | `/gift` | `gift_screen.dart` |
| 6 | حسابي | `/profile` | `profile_screen.dart` |
| 7 | سياراتي | `/vehicles` | `vehicles_screen.dart` |
| 8 | حجوزاتي | `/bookings` | `bookings_screen.dart` |
| 9 | المحفظة | `/wallet` | `wallet_screen.dart` |
| 10 | تفاصيل الباقة | `/package` | `package_and_location_screens.dart` |
| 11 | إذن الموقع | `/location` | `package_and_location_screens.dart` |

---

## ⚙️ الإعداد

### 1. تنزيل خط Cairo
```
https://fonts.google.com/specimen/Cairo
```
ضع الملفات في: `assets/fonts/`

### 2. تشغيل المشروع
```bash
flutter pub get
flutter run
```

### 3. RTL (عربي)
الـ RTL مفعّل تلقائياً في `main.dart`:
```dart
Directionality(textDirection: TextDirection.rtl, child: child!)
```

---

## 🧩 المكونات المشتركة (shared_widgets.dart)

| المكون | الوصف |
|--------|-------|
| `BreezeBottomNav` | شريط التنقل السفلي |
| `GradientButton` | زر بتدرج لوني |
| `PurpleChip` | تاق بنفسجي صغير |
| `StatusBadge` | حالة الحجز (نشط/منتظر/مكتمل/ملغي) |
| `BreezeSearchBox` | صندوق البحث |
| `SectionTitle` | عنوان القسم |

---

## ✅ ملاحظات

- جميع الشاشات تدعم **RTL** بالكامل
- الـ Timer في الرئيسية يعمل فعلياً باستخدام `dart:async`
- التبويبات في حجوزاتي تستخدم `TabController`
- الخريطة في تفاصيل الحجز تستخدم `CustomPainter` للشبكة
- نمط النقاط في شاشة الموقع يستخدم `CustomPainter`
