import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        _buildHero(),
        Expanded(child: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              _buildContactBox(),
              const SizedBox(height: 10),
              _buildMenuSection('الخدمات والحجوزات', [
                {'emoji': '🚗', 'label': 'سياراتي'},
                {'emoji': '⭐', 'label': 'الباقات'},
                {'emoji': '🎟️', 'label': 'تفعيل الباقات'},
              ]),
              const SizedBox(height: 8),
              _buildMenuSection('المالية', [
                {'emoji': '👛', 'label': 'محفظتي'},
                {'emoji': '🧾', 'label': 'الفواتير'},
                {'emoji': '🏷️', 'label': 'أكواد الخصم'},
              ]),
              const SizedBox(height: 8),
              _buildMenuSection('الإعدادات', [
                {'emoji': '⚙️', 'label': 'الإعدادات'},
              ]),
              const SizedBox(height: 10),
              _buildLogoutButton(),
              const SizedBox(height: 20),
            ]),
          ),
        )),
      ]),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 3, onTap: (_) {}),
    );
  }

  Widget _buildHero() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid, AppColors.purpleLight], begin: Alignment.topRight, end: Alignment.bottomLeft)),
      child: SafeArea(bottom: false, child: Stack(children: [
        Positioned(top: -30, left: -30, child: Container(width: 110, height: 110, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.06)))),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), border: Border.all(color: Colors.white.withOpacity(0.3)), borderRadius: BorderRadius.circular(16)),
                  child: const Text('✏️ تعديل', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white))),
              const Text('حسابي', style: TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
              Stack(children: [
                const Text('🔔', style: TextStyle(fontSize: 18)),
                Positioned(top: 0, right: 0, child: Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: AppColors.purpleMid, width: 2)))),
              ]),
            ]),
            const SizedBox(height: 14),
            Container(width: 60, height: 60, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.2), border: Border.all(color: Colors.white.withOpacity(0.4), width: 2.5)),
                child: const Center(child: Text('👤', style: TextStyle(fontSize: 28)))),
            const SizedBox(height: 8),
            const Text('Breeze Client', style: TextStyle(fontFamily: 'Cairo', fontSize: 17, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(height: 3),
            Text('⭐ 0 نقطة · عضو جديد', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white.withOpacity(0.75))),
            const SizedBox(height: 14),
            // Stats row
            Container(
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withOpacity(0.15))),
              clipBehavior: Clip.hardEdge,
              child: Row(children: [
                _statItem('١٢', 'غسلة'),
                _statItem('٣', 'باقة'),
                _statItem('٢٥٠', 'رصيد'),
                _statItem('٤.٨', 'تقييم', isLast: true),
              ]),
            ),
          ]),
        ),
      ])),
    );
  }

  Widget _statItem(String num, String label, {bool isLast = false}) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(border: isLast ? null : Border(left: BorderSide(color: Colors.white.withOpacity(0.15)))),
      child: Column(children: [
        Text(num, style: const TextStyle(fontFamily: 'Cairo', fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Colors.white.withOpacity(0.65))),
      ]),
    ));
  }

  Widget _buildContactBox() {
    return Container(
      decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Column(children: [
        _contactRow('✉️', 'إضافة البريد'),
        const Divider(height: 1, color: AppColors.border),
        _contactRow('📱', '966507222505+'),
      ]),
    );
  }

  Widget _contactRow(String icon, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text('‹', style: TextStyle(fontSize: 16, color: Colors.grey)),
        Row(children: [
          Text(value, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Color(0xFF555555))),
          const SizedBox(width: 8),
          Container(width: 26, height: 26, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Center(child: Text(icon, style: const TextStyle(fontSize: 13)))),
        ]),
      ]),
    );
  }

  Widget _buildMenuSection(String title, List<Map<String, String>> items) {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Padding(padding: const EdgeInsets.only(bottom: 5, right: 3),
          child: Text(title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.muted))),
      Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
        child: Column(children: items.asMap().entries.map((e) {
          final isLast = e.key == items.length - 1;
          return Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('‹', style: TextStyle(fontSize: 16, color: Colors.grey)),
                Row(children: [
                  Text(e.value['label']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  const SizedBox(width: 8),
                  Container(width: 26, height: 26, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(8)),
                      child: Center(child: Text(e.value['emoji']!, style: const TextStyle(fontSize: 13)))),
                ]),
              ]),
            ),
            if (!isLast) const Divider(height: 1, color: AppColors.border),
          ]);
        }).toList()),
      ),
    ]);
  }

  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.redBg, width: 1.5), borderRadius: BorderRadius.circular(14)),
        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('🚪', style: TextStyle(fontSize: 16)),
          SizedBox(width: 8),
          Text('تسجيل الخروج', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.red)),
        ]),
      ),
    );
  }
}
