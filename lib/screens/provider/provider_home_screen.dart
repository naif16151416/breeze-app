import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});
  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  bool _isOnline = true;
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(child: Column(children: [
          _buildHeader(),
          _buildStats(),
          _buildNewRequestBanner(),
          _buildSectionTitle('Incoming Orders'),
          _buildIncomingCard(id: '#4730199', time: 'Today · 12:00 PM', car: 'Tahoe — Chevrolet', loc: 'Al-Nuzha · 2.4 km', price: '59.95 ﷼', type: 'In & Out', isNew: true, countdown: '01:47'),
          _buildIncomingCard(id: '#4724469', time: 'Today · 9:30 PM', car: 'Patrol — Nissan', loc: 'Al-Olaya · 5 km', price: '59.95 ﷼', type: 'In & Out', isNew: false, countdown: '06:35:59'),
          const SizedBox(height: 16),
        ]))),
        _buildBottomNav(),
      ]),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Stack(children: [
        Positioned(top: -25, left: -25, child: Container(width: 90, height: 90, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.06)))),
        Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 18), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Stack(children: [
              const Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
              Positioned(top: 0, right: 0, child: Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: AppColors.purpleMid, width: 1.5)))),
            ]),
            Row(children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.2), border: Border.all(color: Colors.white.withOpacity(0.35), width: 2)),
                  child: const Icon(Icons.person, color: Colors.white, size: 22)),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const Text('Ahmed Al-Qahtani', style: TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
                Text('★ 4.9 · Senior Washer', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.7))),
              ]),
            ]),
          ]),
          const SizedBox(height: 14),
          // Online toggle
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withOpacity(0.15))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              GestureDetector(
                onTap: () => setState(() => _isOnline = !_isOnline),
                child: Container(width: 44, height: 24, decoration: BoxDecoration(color: _isOnline ? const Color(0xFF22C55E) : Colors.grey, borderRadius: BorderRadius.circular(20)),
                    child: AnimatedAlign(duration: const Duration(milliseconds: 200), alignment: _isOnline ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(margin: const EdgeInsets.all(2), width: 20, height: 20, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)))),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(_isOnline ? 'Online — Ready' : 'Offline', style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
                Text(_isOnline ? 'Visible to customers' : 'You are offline', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.65))),
              ]),
            ]),
          ),
        ])),
      ])),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(children: [
        _statCard('3', 'Today', AppColors.orange),
        const SizedBox(width: 8),
        _statCard('247 ﷼', 'Earnings', AppColors.green),
        const SizedBox(width: 8),
        _statCard('4.9', 'Rating', AppColors.purple),
      ]),
    );
  }

  Widget _statCard(String num, String label, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(children: [
        Text(num, style: TextStyle(fontFamily: 'Cairo', fontSize: 17, fontWeight: FontWeight.w900, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted, fontWeight: FontWeight.w600)),
      ]),
    ));
  }

  Widget _buildNewRequestBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.orange, AppColors.orangeDark]), borderRadius: BorderRadius.circular(16)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(8)),
              child: const Text('New Request', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w900, color: Colors.white))),
          const SizedBox(height: 5),
          const Text('1 new order!', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: Colors.white)),
          Text('Respond in 2 min', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.8))),
        ]),
        ElevatedButton(onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.orange, padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: const Text('View →', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w900))),
      ]),
    );
  }

  Widget _buildSectionTitle(String t) => Padding(padding: const EdgeInsets.fromLTRB(12, 0, 12, 8), child: Align(alignment: Alignment.centerRight, child: Text(t, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark))));

  Widget _buildIncomingCard({required String id, required String time, required String car, required String loc, required String price, required String type, required bool isNew, required String countdown}) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: isNew ? AppColors.orange : AppColors.border, width: isNew ? 1.5 : 0.5)),
      child: Column(children: [
        // Head
        Container(padding: const EdgeInsets.all(11), decoration: BoxDecoration(color: isNew ? AppColors.orange.withOpacity(0.06) : Colors.white, borderRadius: const BorderRadius.vertical(top: Radius.circular(15))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              isNew ? _newBadge() : _waitBadge(),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(id, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                Text(time, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
              ]),
            ])),
        const Divider(height: 1, color: AppColors.border),
        // Body
        Padding(padding: const EdgeInsets.all(11), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(width: 36, height: 36, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.directions_car, color: Colors.grey, size: 20)),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(car, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              Text('📍 $loc', style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
            ]),
          ]),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(6)), child: Text(type, style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: AppColors.purple))),
            const SizedBox(height: 4),
            Text(price, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.purple)),
          ]),
        ])),
        // Countdown
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: const BoxDecoration(color: Color(0xFFFFFDF5), border: Border(top: BorderSide(color: Color(0xFFF5E8C0)))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(isNew ? '⏱ Respond within' : '⏰ Time left', style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.orange)),
              Text(countdown, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.orange)),
            ])),
        // Buttons
        Padding(padding: const EdgeInsets.all(8), child: Row(children: [
          if (isNew) ...[
            Expanded(child: _footBtn('✕ Reject', Colors.white, AppColors.red, border: AppColors.redBg)),
            const SizedBox(width: 6),
            Expanded(child: _footBtn('✓ Accept', AppColors.orange, Colors.white)),
          ] else ...[
            Expanded(child: _footBtn('Details', AppColors.purpleBg, AppColors.purple)),
            const SizedBox(width: 6),
            Expanded(child: _footBtn('On the Way →', AppColors.orange, Colors.white)),
          ],
        ])),
      ]),
    );
  }

  Widget _newBadge() => Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4), decoration: BoxDecoration(color: AppColors.orange.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 5, height: 5, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.orange)),
        const SizedBox(width: 4),
        const Text('New', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.orange)),
      ]));

  Widget _waitBadge() => Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(10)),
      child: const Text('Accepted', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.muted)));

  Widget _footBtn(String label, Color bg, Color textColor, {Color? border}) => GestureDetector(
    onTap: () {},
    child: Container(padding: const EdgeInsets.symmetric(vertical: 9), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10), border: border != null ? Border.all(color: border) : null),
        child: Center(child: Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: textColor)))),
  );

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'activeIcon': Icons.home, 'label': 'Home'},
      {'icon': Icons.calendar_today_outlined, 'activeIcon': Icons.calendar_today, 'label': 'Bookings'},
      {'icon': Icons.bar_chart_outlined, 'activeIcon': Icons.bar_chart, 'label': 'Earnings'},
      {'icon': Icons.card_giftcard_outlined, 'activeIcon': Icons.card_giftcard, 'label': 'B2b'},
      {'icon': Icons.person_outline, 'activeIcon': Icons.person, 'label': 'Account'},
    ];
    return Container(
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
      child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: items.asMap().entries.map((e) {
            final isActive = e.key == _navIndex;
            return GestureDetector(
              onTap: () => setState(() => _navIndex = e.key),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Icon(isActive ? e.value['activeIcon'] as IconData : e.value['icon'] as IconData, color: isActive ? AppColors.orange : Colors.grey, size: 22),
                const SizedBox(height: 2),
                Text(e.value['label'] as String, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: isActive ? AppColors.orange : Colors.grey)),
              ]),
            );
          }).toList()))),
    );
  }
}
