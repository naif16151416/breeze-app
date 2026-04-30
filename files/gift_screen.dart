import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class GiftScreen extends StatefulWidget {
  const GiftScreen({super.key});
  @override
  State<GiftScreen> createState() => _GiftScreenState();
}

class _GiftScreenState extends State<GiftScreen> {
  int _tabIndex = 1; // 0=balance, 1=packages

  final _packages = [
    {'num': '5+', 'name': '5 غسلات + 5 مجاناً', 'price': '٢٩٩ ﷼'},
    {'num': '12+', 'name': '10 غسلات + 12 مجاناً', 'price': '٥٩٩ ﷼'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        _buildHero(),
        Expanded(child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              const Text('رقم جوال المستلم', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(height: 6),
              _buildPhoneInput(),
              const SizedBox(height: 10),
              const Text('اسم المرسل (اختياري)', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(height: 6),
              _buildNameInput(),
              const SizedBox(height: 10),
              _buildTabs(),
              const SizedBox(height: 10),
              const Text('اختر باقة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(height: 8),
              ..._packages.map((p) => _packageCard(p)),
              const SizedBox(height: 10),
              GradientButton(label: 'إرسال الهدية', leadingEmoji: '🎁', onTap: () {}),
            ]),
          ),
        )),
      ]),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 2, onTap: (_) {}),
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: SafeArea(bottom: false, child: Stack(children: [
        Positioned(top: -20, left: -20, child: Container(width: 80, height: 80, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.07)))),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          child: Column(children: [
            Container(width: 56, height: 56, decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.2))),
                child: const Center(child: Text('🎁', style: TextStyle(fontSize: 28)))),
            const SizedBox(height: 10),
            const Text('أهدِ من تحب غسلة', style: TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(height: 3),
            Text('أرسل باقة هدية لأي شخص', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white.withOpacity(0.75))),
          ]),
        ),
      ])),
    );
  }

  Widget _buildPhoneInput() {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 1.5), borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.hardEdge,
      child: Row(children: [
        Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Text('(0)5xxxxxxxx', textAlign: TextAlign.end, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
        )),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          decoration: BoxDecoration(color: AppColors.purpleBg, border: Border(left: BorderSide(color: AppColors.border))),
          child: const Text('🇸🇦 +966', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.purple)),
        ),
      ]),
    );
  }

  Widget _buildNameInput() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 1.5), borderRadius: BorderRadius.circular(14)),
      child: const Text('اكتب اسمك...', textAlign: TextAlign.end, style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
    );
  }

  Widget _buildTabs() {
    return Row(children: [
      Expanded(child: GestureDetector(
        onTap: () => setState(() => _tabIndex = 0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: _tabIndex == 0 ? AppColors.purple : AppColors.purpleBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: const Center(child: Text('💳 رصيد بالحفظة', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white))),
        ),
      )),
      const SizedBox(width: 8),
      Expanded(child: GestureDetector(
        onTap: () => setState(() => _tabIndex = 1),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: _tabIndex == 1 ? AppColors.purple : AppColors.purpleBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('🏷️ باقات التوفير ', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: _tabIndex == 1 ? Colors.white : AppColors.purpleLight)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(6)),
                child: const Text('الأكثر', style: TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w900, color: Colors.white))),
          ]),
        ),
      )),
    ]);
  }

  Widget _packageCard(Map<String, String> p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(p['name']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          const SizedBox(height: 3),
          Text(p['price']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.orange)),
        ])),
        const SizedBox(width: 10),
        Stack(clipBehavior: Clip.none, children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.purpleLight, AppColors.purple]), borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(p['num']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)))),
          Positioned(top: -5, right: -5, child: Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(6)),
              child: const Text('مجانا', style: TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w700, color: Colors.white)))),
        ]),
      ]),
    );
  }
}
