import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});
  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  int _selectedCar = 0;

  final _cars = [
    {'emoji': '🏎️', 'name': 'بورش كايمن', 'plate': 'ر س م · ١٢٣٤', 'type': 'رياضية'},
    {'emoji': '🚗', 'name': 'تويوتا كامري', 'plate': 'أ ب ج · ٥٦٧٨', 'type': 'سيدان'},
    {'emoji': '🚙', 'name': 'لكزس LX 570', 'plate': 'د هـ و · ٩٠١٢', 'type': 'SUV'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        title: const Text('سياراتي'),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
        leading: const SizedBox(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: GestureDetector(
              onTap: () {},
              child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(18)),
                  child: const Text('➕ أضف', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white))),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          _buildAddBanner(),
          const Padding(padding: EdgeInsets.fromLTRB(16, 8, 16, 6), child: Align(alignment: Alignment.centerRight, child: Text('سياراتي المسجلة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: List.generate(_cars.length, (i) => _carCard(i))),
          ),
          const SizedBox(height: 20),
        ]),
      ),
      bottomNavigationBar: BreezeBottomNav(activeIndex: 3, onTap: (_) {}),
    );
  }

  Widget _buildAddBanner() {
    return Container(
      margin: const EdgeInsets.all(14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.hardEdge,
      child: Stack(children: [
        Positioned(left: -5, bottom: -5, child: Opacity(opacity: 0.1, child: const Text('🚗', style: TextStyle(fontSize: 56)))),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withOpacity(0.2))),
              child: const Center(child: Text('🚗', style: TextStyle(fontSize: 20)))),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('أضف سيارة جديدة', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(height: 3),
            Text('سجّل سيارتك لتجربة أسهل', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.7))),
          ]),
        ]),
      ]),
    );
  }

  Widget _carCard(int index) {
    final car = _cars[index];
    final isSelected = _selectedCar == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedCar = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.purpleBg : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: isSelected ? AppColors.purple : AppColors.border, width: 1.5),
          boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(13),
            child: Row(children: [
              // Car emoji box
              Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(12)),
                  child: Center(child: Text(car['emoji']!, style: const TextStyle(fontSize: 24)))),
              const SizedBox(width: 10),
              // Car info
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(car['name']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                const SizedBox(height: 3),
                PurpleChip(car['plate']!),
                const SizedBox(height: 4),
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(6)),
                    child: Text(car['type']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.muted))),
              ])),
              const SizedBox(width: 10),
              // Checkbox
              Container(width: 22, height: 22, decoration: BoxDecoration(shape: BoxShape.circle,
                  color: isSelected ? AppColors.purple : Colors.white, border: Border.all(color: isSelected ? AppColors.purple : AppColors.border, width: 2)),
                  child: isSelected ? const Center(child: Text('✓', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700))) : null),
            ]),
          ),
          // Action buttons
          Container(
            decoration: BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
            child: Row(children: [
              _actionBtn('✏️ تعديل', AppColors.purple, hasBorder: true),
              _actionBtn('⭐ افتراضي', AppColors.orange, hasBorder: true),
              _actionBtn('🗑️ حذف', AppColors.red),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _actionBtn(String label, Color color, {bool hasBorder = false}) {
    return Expanded(child: GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(border: hasBorder ? Border(left: BorderSide(color: AppColors.border)) : null),
        child: Center(child: Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: color))),
      ),
    ));
  }
}
