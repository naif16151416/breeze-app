import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BookingDetailsScreen extends StatefulWidget {
  const BookingDetailsScreen({super.key});
  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  int _selectedDay = 2;
  int _selectedTime = 1;
  final Set<int> _selectedExtras = {0};

  final _days = [
    {'num': '٢٧', 'label': 'اليوم'},
    {'num': '٢٨', 'label': 'ثلاثاء'},
    {'num': '٢٩', 'label': 'أربعاء'},
    {'num': '٣٠', 'label': 'خميس'},
    {'num': '١', 'label': 'جمعة'},
  ];

  final _times = ['9:00 AM', '10:15 AM', '11:30 AM', '12:00 PM', '2:00 PM', '3:15 PM'];
  final _naSlots = {3};

  final _extras = [
    {'emoji': '🔵', 'name': 'تلميع الإطارات', 'price': '+٢٩ ﷼'},
    {'emoji': '🌸', 'name': 'معطر السيارة', 'price': '+١٥ ﷼'},
    {'emoji': '⚙️', 'name': 'تنظيف المحرك', 'price': '+٤٩ ﷼'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('تفاصيل الحجز'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
        leading: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.purpleBg, shape: BoxShape.circle),
            child: const Icon(Icons.chevron_right, color: AppColors.purple, size: 20)),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          _buildMap(),
          _buildCarSelector(),
          _buildDatePicker(),
          _buildTimePicker(),
          _buildExtras(),
          const SizedBox(height: 80),
        ]),
      ),
      bottomNavigationBar: _buildSummaryBar(),
    );
  }

  Widget _buildMap() {
    return Stack(children: [
      Container(
        height: 110,
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFD4E8D4), Color(0xFFC8E0C8)])),
        child: Stack(children: [
          // Grid overlay
          CustomPaint(size: const Size(double.infinity, 110), painter: _GridPainter()),
          const Center(child: Text('📍', style: TextStyle(fontSize: 26))),
          Positioned(bottom: 8, right: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: const Text('🏠 بيتي — Twaiq', style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: AppColors.purple)))),
        ]),
      ),
    ]);
  }

  Widget _buildCarSelector() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppColors.border, width: 4))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('اختر السيارة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _carChip('🏎️', 'بورش كايمن', 'ر س م', selected: true)),
          const SizedBox(width: 8),
          Expanded(child: _carChip('🚗', '+ أضف', '', isAdd: true)),
        ]),
      ]),
    );
  }

  Widget _carChip(String emoji, String name, String plate, {bool selected = false, bool isAdd = false}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: isAdd ? AppColors.purpleLight : AppColors.purple, width: 1.5, style: isAdd ? BorderStyle.solid : BorderStyle.solid),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 3),
        Text(name, style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: isAdd ? AppColors.purple : AppColors.textDark)),
        if (plate.isNotEmpty) Text(plate, style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, color: AppColors.muted)),
      ]),
    );
  }

  Widget _buildDatePicker() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppColors.border, width: 4))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('أبريل / مايو', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.orange)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_days.length, (i) {
            final isSelected = _selectedDay == i;
            return GestureDetector(
              onTap: () => setState(() => _selectedDay = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.purple : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(children: [
                  Text(_days[i]['num']!, style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: isSelected ? Colors.white : AppColors.muted)),
                  Text(_days[i]['label']!, style: TextStyle(fontFamily: 'Cairo', fontSize: 7, color: isSelected ? Colors.white70 : AppColors.muted)),
                ]),
              ),
            );
          }),
        ),
      ]),
    );
  }

  Widget _buildTimePicker() {
    return Container(
      padding: const EdgeInsets.all(14),
      color: Colors.white,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 2.5, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: _times.length,
        itemBuilder: (_, i) {
          final isNA = _naSlots.contains(i);
          final isSelected = _selectedTime == i;
          return GestureDetector(
            onTap: isNA ? null : () => setState(() => _selectedTime = i),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppColors.purple : (isNA ? const Color(0xFFF5F5F5) : Colors.white),
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(child: Text(_times[i],
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : (isNA ? Colors.grey.withOpacity(0.5) : const Color(0xFF666666))))),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExtras() {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Text('الخدمات الإضافية', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_extras.length, (i) {
            final isAdded = _selectedExtras.contains(i);
            return GestureDetector(
              onTap: () => setState(() => isAdded ? _selectedExtras.remove(i) : _selectedExtras.add(i)),
              child: Container(
                width: (MediaQuery.of(context).size.width - 50) / 3,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: isAdded ? AppColors.purple : AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(14),
                  color: isAdded ? AppColors.purpleBg : Colors.white,
                ),
                child: Column(children: [
                  Container(width: 38, height: 38, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(10)),
                      child: Center(child: Text(_extras[i]['emoji']!, style: const TextStyle(fontSize: 17)))),
                  const SizedBox(height: 5),
                  Text(_extras[i]['name']!, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 3),
                  Text(_extras[i]['price']!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.orange)),
                ]),
              ),
            );
          }),
        ),
      ),
    ]);
  }

  Widget _buildSummaryBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
      child: SafeArea(top: false, child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.purple, AppColors.purpleMid]), borderRadius: BorderRadius.circular(14)),
              child: const Text('تأكيد الحجز ✓', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('الإجمالي', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: AppColors.muted)),
            const Text('٨٨.٩٥ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.purple)),
          ]),
        ],
      )),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey.withOpacity(0.2)..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 14) { canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint); }
    for (double y = 0; y < size.height; y += 14) { canvas.drawLine(Offset(0, y), Offset(size.width, y), paint); }
  }

  @override
  bool shouldRepaint(_) => false;
}
