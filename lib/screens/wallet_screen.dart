import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      appBar: AppBar(
        title: const Text('محفظتي'),
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), shape: BoxShape.circle),
            child: const Icon(Icons.chevron_right, color: Colors.white, size: 20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          _buildBalanceCard(),
          const SizedBox(height: 14),
          _buildGiftCard(),
          const SizedBox(height: 14),
          _buildQuickActions(),
          const SizedBox(height: 20),
        ]),
      ),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 3, onTap: (_) {}),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.purple, AppColors.purpleMid, AppColors.purpleLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.25), blurRadius: 20, offset: const Offset(0, 6))],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(children: [
        Positioned(top: -30, left: -30, child: Container(width: 110, height: 110, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.07)))),
        Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.2))),
                child: const Center(child: Text('👛', style: TextStyle(fontSize: 20)))),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('الرصيد المتاح', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.7))),
              const SizedBox(height: 4),
              const Text('٢٥٠.٠٠ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white, height: 1)),
              const SizedBox(height: 3),
              Text('آخر تحديث: اليوم', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.55))),
            ]),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _balStat('+٥٠٠', 'إجمالي الشحن')),
            const SizedBox(width: 8),
            Expanded(child: _balStat('-٢٥٠', 'إجمالي الصرف')),
            const SizedBox(width: 8),
            Expanded(child: _balStat('١٢', 'عدد العمليات')),
          ]),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), border: Border.all(color: Colors.white.withOpacity(0.3)), borderRadius: BorderRadius.circular(14)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('➕', style: TextStyle(fontSize: 14)),
                SizedBox(width: 6),
                Text('شحن الرصيد', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  Widget _balStat(String num, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white.withOpacity(0.15))),
      child: Column(children: [
        Text(num, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 7, color: Colors.white.withOpacity(0.65))),
      ]),
    );
  }

  Widget _buildGiftCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.orange, AppColors.orangeDark], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.25), blurRadius: 20, offset: const Offset(0, 6))],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(children: [
        Positioned(top: -30, left: -30, child: Container(width: 110, height: 110, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.08)))),
        Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.2))),
                child: const Center(child: Text('🎁', style: TextStyle(fontSize: 20)))),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('بطاقة الهدايا', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w700)),
              const SizedBox(height: 3),
              Text('أرسل وأستقبل الهدايا', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.7))),
            ]),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _giftStat('هدايا مستلمة', '٥٩.٩٥ ﷼')),
            const SizedBox(width: 10),
            Expanded(child: _giftStat('هدايا مرسلة', '١٤٩ ﷼')),
          ]),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), border: Border.all(color: Colors.white.withOpacity(0.3)), borderRadius: BorderRadius.circular(14)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('🎁', style: TextStyle(fontSize: 14)),
                SizedBox(width: 6),
                Text('إرسال هدية جديدة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  Widget _giftStat(String label, String num) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.2))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.75))),
        const SizedBox(height: 4),
        Text(num, style: const TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
      ]),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'emoji': '➕', 'label': 'شحن', 'bg': [const Color(0xFFE8F5E9), const Color(0xFFC8E6C9)]},
      {'emoji': '📤', 'label': 'إرسال', 'bg': [AppColors.purpleBg, AppColors.purpleBg2]},
      {'emoji': '🎁', 'label': 'هدية', 'bg': [const Color(0xFFFFF4D6), const Color(0xFFFFE8A0)]},
      {'emoji': '📋', 'label': 'السجل', 'bg': [const Color(0xFFEDF5F9), const Color(0xFFD5E8F5)]},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('إجراءات سريعة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: actions.map((a) {
          final colors = a['bg'] as List<Color>;
          return GestureDetector(
            onTap: () {},
            child: Column(children: [
              Container(width: 48, height: 48, decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(a['emoji'] as String, style: const TextStyle(fontSize: 20)))),
              const SizedBox(height: 6),
              Text(a['label'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            ]),
          );
        }).toList()),
      ]),
    );
  }
}
