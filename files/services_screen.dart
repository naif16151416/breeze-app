import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});
  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  int _filterIndex = 0;
  final _filters = ['الكل', 'غسيل', 'تلميع', 'بخار'];

  final _services = [
    {'emoji': '🫧', 'name': 'غسلة داخلي وخارجي', 'desc': 'تنظيف شامل مع كنس المراتب', 'price': '٥٩.٩٥ ﷼', 'dur': '45', 'popular': true},
    {'emoji': '✨', 'name': 'التلميع الداخلي', 'desc': 'تنظيف عميق وتلميع الديكور', 'price': '٢٩٩ ﷼', 'dur': '90', 'popular': false},
    {'emoji': '💨', 'name': 'غسيل بالبخار', 'desc': 'تنظيف عميق بالبخار', 'price': '١٤٩ ﷼', 'dur': '60', 'popular': false},
    {'emoji': '🚿', 'name': 'غسيل خارجي فقط', 'desc': 'غسيل سريع وكامل للهيكل', 'price': '٣٩ ﷼', 'dur': '20', 'popular': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(),
          const BreezeSearchBox(hint: 'ابحث عن خدمة...'),
          _buildFilters(),
          Expanded(child: _buildServiceList()),
        ],
      ),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 0, onTap: (_) {}),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('← رجوع', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.7))),
            const Text('الخدمات', style: TextStyle(fontFamily: 'Cairo', fontSize: 17, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(width: 40),
          ]),
          const SizedBox(height: 6),
          Text('اختر الخدمة المناسبة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white.withOpacity(0.7))),
        ]),
      )),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => setState(() => _filterIndex = i),
          child: Container(
            margin: const EdgeInsets.only(left: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: _filterIndex == i ? AppColors.purple : AppColors.purpleBg,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(_filters[i],
                style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700,
                    color: _filterIndex == i ? Colors.white : AppColors.purpleMid)),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _services.length,
      itemBuilder: (_, i) => _serviceCard(_services[i]),
    );
  }

  Widget _serviceCard(Map<String, dynamic> s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 1.5), borderRadius: BorderRadius.circular(16), color: Colors.white),
      child: Row(
        children: [
          // Emoji box
          Stack(clipBehavior: Clip.none, children: [
            Container(width: 54, height: 54, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text(s['emoji'] as String, style: const TextStyle(fontSize: 24)))),
            if (s['popular'] == true)
              Positioned(top: -5, right: -5, child: Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(6)),
                  child: const Text('الأكثر', style: TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w900, color: Colors.white)))),
          ]),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(s['name'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 3),
            Text(s['desc'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted, height: 1.5)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(s['price'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.orange)),
              Row(children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(8)),
                    child: const Text('احجز', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white))),
                const SizedBox(width: 6),
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(8)),
                    child: Text('⏱ ${s['dur']}د', style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: AppColors.purple))),
              ]),
            ]),
          ])),
        ],
      ),
    );
  }
}
