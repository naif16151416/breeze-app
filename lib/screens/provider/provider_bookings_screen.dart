import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProviderBookingsScreen extends StatefulWidget {
  const ProviderBookingsScreen({super.key});
  @override
  State<ProviderBookingsScreen> createState() => _ProviderBookingsScreenState();
}

class _ProviderBookingsScreenState extends State<ProviderBookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        _buildHeader(),
        _buildTabs(),
        Expanded(child: TabBarView(controller: _tabController, children: [
          _buildUpcomingList(),
          _buildPastList(),
        ])),
      ]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 14), child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Stack(children: [
            const Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
            Positioned(top: 0, right: 0, child: Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: AppColors.purpleMid, width: 1.5)))),
          ]),
          const Text('Bookings', style: TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
          const SizedBox(width: 22),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _statCard('12', 'Total'),
          const SizedBox(width: 8),
          _statCard('3', 'Upcoming'),
          const SizedBox(width: 8),
          _statCard('9', 'Completed'),
        ]),
      ]))),
    );
  }

  Widget _statCard(String n, String l) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 9),
    decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(11), border: Border.all(color: Colors.white.withOpacity(0.15))),
    child: Column(children: [
      Text(n, style: const TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
      Text(l, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Colors.white.withOpacity(0.65))),
    ]),
  ));

  Widget _buildTabs() {
    return Container(color: Colors.white, child: TabBar(
      controller: _tabController,
      labelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700),
      unselectedLabelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11),
      labelColor: AppColors.orange,
      unselectedLabelColor: AppColors.muted,
      indicatorColor: AppColors.orange,
      tabs: [
        _tab('Upcoming', '3'),
        _tab('Past', '9'),
      ],
    ));
  }

  Tab _tab(String label, String count) => Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [
    Text(label),
    const SizedBox(width: 4),
    Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1), decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(8)),
        child: Text(count, style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w800, color: AppColors.purple))),
  ]));

  Widget _buildUpcomingList() {
    return ListView(padding: const EdgeInsets.all(12), children: [
      _sectionLabel('Active now'),
      _bookingCard(id: '#4730144', date: 'Today · 9:00 AM', type: 'Full Wash (In & Out)', car: 'Tahoe — Chev.', carColor: 'Black', plate: '740', price: '59.95 ﷼', status: 'active', timerLabel: 'Time passed', timerVal: '00:55:59', progress: 0.6),
      _sectionLabel('Upcoming'),
      _bookingCard(id: '#4724469', date: 'Today · 9:30 PM', type: 'Full Wash (In & Out)', car: 'Patrol — Nissan', carColor: 'White', plate: '740', price: '59.95 ﷼', status: 'upcoming', timerLabel: 'Time left', timerVal: '06:35:59'),
      _bookingCard(id: '#4718832', date: 'Tomorrow · 11:00 AM', type: 'Interior Polish', car: 'Camry — Toyota', carColor: 'Silver', plate: '512', price: '299.00 ﷼', status: 'upcoming', timerLabel: 'Time left', timerVal: '20:45:00'),
      _reorderBanner(),
    ]);
  }

  Widget _buildPastList() {
    return ListView(padding: const EdgeInsets.all(12), children: [
      _sectionLabel('Recent past'),
      _bookingCard(id: '#4710055', date: 'Yesterday · 2:00 PM', type: 'Full Wash (In & Out)', car: 'LX 570 — Lexus', carColor: 'Black', plate: '901', price: '59.95 ﷼', status: 'done'),
      _bookingCard(id: '#4705318', date: '28 Apr · 10:15 AM', type: 'Steam Wash', car: 'Cayenne — Porsche', carColor: 'Red', plate: '234', price: '149.00 ﷼', status: 'done'),
    ]);
  }

  Widget _sectionLabel(String t) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(t, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.muted)));

  Widget _bookingCard({required String id, required String date, required String type, required String car, required String carColor, required String plate, required String price, required String status, String? timerLabel, String? timerVal, double? progress}) {
    final isActive = status == 'active';
    final isUpcoming = status == 'upcoming';
    final isDone = status == 'done';
    final borderColor = isActive ? AppColors.green : (isUpcoming ? AppColors.orange : AppColors.border);
    final headBg = isActive ? AppColors.green.withOpacity(0.06) : (isUpcoming ? AppColors.orange.withOpacity(0.06) : const Color(0xFFFAFAFA));

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: borderColor, width: isActive || isUpcoming ? 1.5 : 0.5),
          boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(children: [
        // Head
        Container(padding: const EdgeInsets.all(11), decoration: BoxDecoration(color: headBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(14))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _statusPill(status),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(id, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                Text(date, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
                Text(type, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textDark)),
              ]),
            ])),
        // Timer
        if (timerVal != null) Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: const BoxDecoration(color: Color(0xFFFFFDF5), border: Border(top: BorderSide(color: Color(0xFFF5E8C0)), bottom: BorderSide(color: Color(0xFFF5E8C0)))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(timerLabel!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.orange)),
              Text(timerVal, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.orange)),
            ])),
        // Car row
        Padding(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(width: 38, height: 38, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.directions_car, color: Colors.grey, size: 20)),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(car, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              Text(carColor, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
            ]),
          ]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(border: Border.all(color: const Color(0xFF333333), width: 1.5), borderRadius: BorderRadius.circular(5)),
              child: Text(plate, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark))),
        ])),
        // Progress
        if (progress != null) Padding(padding: const EdgeInsets.fromLTRB(11, 0, 11, 8), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('${(progress * 100).toInt()}%', style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.green)),
            const Text('Washing', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.green, fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 4),
          ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: progress, minHeight: 5, backgroundColor: const Color(0xFFF0F0F0), valueColor: const AlwaysStoppedAnimation<Color>(AppColors.green))),
        ])),
        // Footer
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9), decoration: BoxDecoration(color: isDone ? Colors.white : AppColors.purpleBg, borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(price, style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: isDone ? AppColors.green : AppColors.purple)),
              Row(children: [
                if (isActive) _footBtn('✓ Finish', AppColors.green, Colors.white),
                if (isActive) const SizedBox(width: 6),
                if (isActive) _footBtn('Navigate', Colors.white, AppColors.purple, border: AppColors.purple),
                if (isUpcoming) _footBtn('On the Way', AppColors.orange, Colors.white),
                if (isDone) _footBtn('View details', const Color(0xFFF0F0F0), const Color(0xFF666666)),
              ]),
            ])),
      ]),
    );
  }

  Widget _statusPill(String status) {
    switch (status) {
      case 'active': return _pill('In Progress', AppColors.green.withOpacity(0.1), AppColors.green, AppColors.green);
      case 'upcoming': return _pill('Accepted', const Color(0xFFFFF4E0), AppColors.orange, AppColors.orange);
      case 'done': return _pill('Completed', const Color(0xFFF0F0F0), const Color(0xFF666666), const Color(0xFFAAAAAA));
      default: return const SizedBox();
    }
  }

  Widget _pill(String label, Color bg, Color textColor, Color dotColor) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor)),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: textColor)),
    ]),
  );

  Widget _footBtn(String label, Color bg, Color textColor, {Color? border}) => GestureDetector(
    onTap: () {},
    child: Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8), border: border != null ? Border.all(color: border) : null),
        child: Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: textColor))),
  );

  Widget _reorderBanner() => GestureDetector(
    onTap: () {},
    child: Container(margin: const EdgeInsets.only(top: 4), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.orange, AppColors.orangeDark]), borderRadius: BorderRadius.circular(14)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(width: 30, height: 30, decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.refresh, color: Colors.white, size: 16)),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('Repeat last order', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
            Text('Full Wash · 59.95 ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.8))),
          ]),
        ])),
  );

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
      child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _navItem(Icons.home_outlined, 'Home', false),
            _navItem(Icons.calendar_today, 'Bookings', true),
            _navItem(Icons.bar_chart_outlined, 'Earnings', false),
            _navItem(Icons.card_giftcard_outlined, 'B2b', false),
            _navItem(Icons.person_outline, 'Account', false),
          ]))),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppColors.orange : Colors.grey, size: 22),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: active ? AppColors.orange : Colors.grey)),
  ]);
}
