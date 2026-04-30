import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});
  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
          _buildActiveBookings(),
          _buildCompletedBookings(),
          _buildCancelledBookings(),
        ])),
      ]),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 1, onTap: (_) {}),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topRight, end: Alignment.bottomLeft)),
      child: SafeArea(bottom: false, child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Stack(children: [
              const Text('🔔', style: TextStyle(fontSize: 18)),
              Positioned(top: 0, right: 0, child: Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: AppColors.purpleMid, width: 1.5)))),
            ]),
            const Text('حجوزاتي', style: TextStyle(fontFamily: 'Cairo', fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(width: 22),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _statCard('١٢', 'إجمالي')),
            const SizedBox(width: 8),
            Expanded(child: _statCard('٢', 'نشطة')),
            const SizedBox(width: 8),
            Expanded(child: _statCard('٩', 'مكتملة')),
          ]),
        ]),
      )),
    );
  }

  Widget _statCard(String num, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.15))),
      child: Column(children: [
        Text(num, style: const TextStyle(fontFamily: 'Cairo', fontSize: 19, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Colors.white.withOpacity(0.65))),
      ]),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w600),
        labelColor: AppColors.purple,
        unselectedLabelColor: AppColors.muted,
        indicatorColor: AppColors.purple,
        tabs: [
          _tab('النشطة', '٢'),
          _tab('المكتملة', '٩'),
          _tab('الملغاة', '١'),
        ],
      ),
    );
  }

  Tab _tab(String label, String count) {
    return Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [
      Text(label),
      const SizedBox(width: 4),
      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1), decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(8)),
          child: Text(count, style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w800, color: AppColors.purple))),
    ]));
  }

  Widget _buildActiveBookings() {
    return ListView(padding: const EdgeInsets.fromLTRB(14, 10, 14, 10), children: [
      _bookingCard(
        id: 'حجز #١٨', date: 'اليوم · ١٠:١٥ ص',
        status: BookingStatus.active, emoji: '🏎️',
        service: 'غسلة داخلي وخارجي', car: 'بورش كايمن · ر س م',
        price: '٥٩.٩٥ ﷼', progress: 0.6, progressLabel: 'جاري التنظيف',
        buttons: [_bookBtn('📍 تتبع البايكر', AppColors.purple, Colors.white)],
      ),
      _bookingCard(
        id: 'حجز #١٦', date: '٢٩ أبريل · ١٠:١٥ ص',
        status: BookingStatus.pending, emoji: '🚗',
        service: 'تلميع داخلي', car: 'تويوتا كامري · أ ب ج',
        price: '٢٩٩ ﷼',
        buttons: [
          _bookBtn('إلغاء', Colors.white, AppColors.red, border: AppColors.redBg),
          const SizedBox(width: 6),
          _bookBtn('تعديل', Colors.white, AppColors.purple, border: AppColors.purple),
        ],
      ),
      _reorderBanner(),
    ]);
  }

  Widget _buildCompletedBookings() {
    return ListView(padding: const EdgeInsets.fromLTRB(14, 10, 14, 10), children: [
      _bookingCard(id: 'حجز #١٥', date: '٢٠ أبريل', status: BookingStatus.done, emoji: '🚙', service: 'غسلة داخلي وخارجي', car: 'لكزس LX · د هـ و', price: '٥٩.٩٥ ﷼',
          buttons: [_bookBtn('إعادة حجز', AppColors.orange, Colors.white)]),
    ]);
  }

  Widget _buildCancelledBookings() {
    return ListView(padding: const EdgeInsets.fromLTRB(14, 10, 14, 10), children: [
      _bookingCard(id: 'حجز #١٣', date: '١٠ أبريل', status: BookingStatus.cancelled, emoji: '🚗', service: 'تلميع داخلي', car: 'تويوتا كامري · أ ب ج', price: '٢٩٩ ﷼', buttons: []),
    ]);
  }

  Widget _bookingCard({required String id, required String date, required BookingStatus status, required String emoji, required String service, required String car, required String price, double? progress, String? progressLabel, required List<Widget> buttons}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(12, 12, 12, 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          StatusBadge(status),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(id, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            const SizedBox(height: 2),
            Text(date, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
          ]),
        ])),
        Padding(padding: const EdgeInsets.fromLTRB(12, 0, 12, 10), child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(service, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 2),
            Text(car, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
          ])),
          const SizedBox(width: 10),
          Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22)))),
        ])),
        if (progress != null) Padding(padding: const EdgeInsets.fromLTRB(12, 0, 12, 10), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('${(progress * 100).toInt()}٪', style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.purple)),
            Text(progressLabel!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
          ]),
          const SizedBox(height: 4),
          ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: progress, minHeight: 5, backgroundColor: const Color(0xFFF0F0F0),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.purple))),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(children: buttons),
            Text(price, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.purple)),
          ]),
        ),
      ]),
    );
  }

  Widget _bookBtn(String label, Color bg, Color textColor, {Color? border}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8), border: border != null ? Border.all(color: border) : null),
        child: Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: textColor)),
      ),
    );
  }

  Widget _reorderBanner() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.only(top: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.orange, AppColors.orangeDark]), borderRadius: BorderRadius.circular(14)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(width: 32, height: 32, decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
              child: const Center(child: Text('🔄', style: TextStyle(fontSize: 15)))),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('إعادة طلب آخر حجز', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 2),
            Text('غسلة داخلي وخارجي · ٥٩.٩٥ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.8))),
          ]),
        ]),
      ),
    );
  }
}
