import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

// ═══════════════════════════════════════════
// SCREEN 10 — PACKAGE DETAILS
// ═══════════════════════════════════════════
class PackageDetailsScreen extends StatefulWidget {
  const PackageDetailsScreen({super.key});
  @override
  State<PackageDetailsScreen> createState() => _PackageDetailsScreenState();
}

class _PackageDetailsScreenState extends State<PackageDetailsScreen> {
  int _selectedPayment = 0;
  final _totalWashes = 10;
  final _usedWashes = 3;

  final _paymentMethods = [
    {'label': 'آبل باي', 'badge': ' Pay', 'badgeBg': Colors.black, 'sub': null},
    {'label': 'البطاقة الائتمانية', 'badge': 'VISA', 'badgeBg': const Color(0xFF1A1F71), 'sub': null},
    {'label': 'تابي', 'badge': 'tabby', 'badgeBg': const Color(0xFF3D9970), 'sub': '4 دفعات'},
    {'label': 'تمارا', 'badge': 'تمارا', 'badgeBg': null, 'isGradient': true, 'sub': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      appBar: AppBar(
        title: const Text('تفاصيل الباقة'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
        leading: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.purpleBg, shape: BoxShape.circle),
            child: const Icon(Icons.chevron_right, color: AppColors.purple, size: 20)),
      ),
      body: Column(children: [
        Expanded(child: SingleChildScrollView(child: Column(children: [
          _buildPkgHero(),
          _buildProgress(),
          _buildPriceDetails(),
          _buildPaymentMethods(),
          const SizedBox(height: 16),
        ]))),
        _buildPayBtn(),
      ]),
    );
  }

  Widget _buildPkgHero() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: Stack(children: [
        Positioned(top: -20, left: -20, child: Container(width: 80, height: 80, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.06)))),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(width: 72, height: 72, decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.25))),
                child: const Center(child: Text('5+', style: TextStyle(fontFamily: 'Cairo', fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)))),
            Positioned(top: -7, right: -7, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(8)),
                child: const Text('مجانا', style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: Colors.white)))),
          ]),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('5 غسلات + 5 مجاناً', style: TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(height: 4),
            Text('10 غسلات · صلاحيتها 4 أشهر', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white.withOpacity(0.75))),
          ]),
        ]),
      ]),
    );
  }

  Widget _buildProgress() {
    final progress = _usedWashes / _totalWashes;
    return Container(
      padding: const EdgeInsets.all(14),
      color: Colors.white,
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('$_usedWashes / $_totalWashes', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.purple)),
          const Text('تقدم الباقة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        ]),
        const SizedBox(height: 10),
        ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: progress, minHeight: 8, backgroundColor: AppColors.purpleBg,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.purple))),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: List.generate(_totalWashes, (i) {
          final isDone = i < _usedWashes;
          final isCurrent = i == _usedWashes;
          return Column(children: [
            Container(width: 20, height: 20, decoration: BoxDecoration(shape: BoxShape.circle,
                color: isDone ? AppColors.purple : (isCurrent ? AppColors.orange : Colors.white),
                border: Border.all(color: isDone ? AppColors.purple : (isCurrent ? AppColors.orange : AppColors.border), width: 2)),
                child: Center(child: Text(isDone ? '✓' : '${i + 1}',
                    style: TextStyle(fontSize: isDone ? 9 : 7, fontWeight: FontWeight.w700,
                        color: (isDone || isCurrent) ? Colors.white : AppColors.muted)))),
            const SizedBox(height: 3),
            Text('${i + 1}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 7, color: AppColors.muted)),
          ]);
        })),
      ]),
    );
  }

  Widget _buildPriceDetails() {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(14),
      color: Colors.white,
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('تفاصيل الدفع', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 10),
        _priceRow('سعر الباقة', '٢٦٠ ﷼'),
        _priceRow('ضريبة 15%', '٣٩ ﷼'),
        _priceRow('الإجمالي شامل الضريبة', '٢٩٩ ﷼', isTotal: true),
      ]),
    );
  }

  Widget _priceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(value, style: TextStyle(fontFamily: 'Cairo', fontSize: isTotal ? 15 : 12, fontWeight: isTotal ? FontWeight.w900 : FontWeight.w700, color: isTotal ? AppColors.purple : AppColors.textDark)),
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: AppColors.muted)),
      ]),
    );
  }

  Widget _buildPaymentMethods() {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(14),
      color: Colors.white,
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('طريقة الدفع', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 6),
        ...List.generate(_paymentMethods.length, (i) {
          final m = _paymentMethods[i];
          final isSelected = _selectedPayment == i;
          final isGradient = m['isGradient'] == true;
          return GestureDetector(
            onTap: () => setState(() => _selectedPayment = i),
            child: Column(children: [
              Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                // Radio
                Container(width: 18, height: 18, decoration: BoxDecoration(shape: BoxShape.circle, color: isSelected ? AppColors.orange : Colors.white, border: Border.all(color: isSelected ? AppColors.orange : Colors.grey.shade300, width: 2)),
                    child: isSelected ? Container(margin: const EdgeInsets.all(3), decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)) : null),
                Row(children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(m['label'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                    if (m['sub'] != null) Text(m['sub'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
                  ]),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isGradient ? null : m['badgeBg'] as Color?,
                      gradient: isGradient ? const LinearGradient(colors: [Color(0xFFF97316), Color(0xFFEF4444)]) : null,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(m['badge'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white)),
                  ),
                ]),
              ])),
              if (i < _paymentMethods.length - 1) Divider(height: 1, color: AppColors.border),
            ]),
          );
        }),
      ]),
    );
  }

  Widget _buildPayBtn() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        color: AppColors.purple,
        child: SafeArea(top: false, child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('ادفع باستخدام Pay · ٢٩٩ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
        ])),
      ),
    );
  }
}

// ═══════════════════════════════════════════
// SCREEN 11 — LOCATION PERMISSION
// ═══════════════════════════════════════════
class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.purpleBg,
      body: SafeArea(child: Stack(children: [
        // Background pattern
        Positioned.fill(child: CustomPaint(painter: _DotPatternPainter())),
        // Decorative circles
        Positioned(top: -40, left: -40, child: Container(width: 140, height: 140, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.purple.withOpacity(0.08)), color: AppColors.purple.withOpacity(0.05)))),
        Positioned(bottom: -60, right: -50, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.orange.withOpacity(0.08)), color: AppColors.orange.withOpacity(0.04)))),
        // Main content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            _buildIcon(),
            const SizedBox(height: 24),
            _buildContent(),
            const SizedBox(height: 24),
            _buildFeatures(),
            const SizedBox(height: 26),
            _buildButtons(context),
          ]),
        ),
      ])),
    );
  }

  Widget _buildIcon() {
    return Stack(alignment: Alignment.center, children: [
      Container(width: 106, height: 106, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange.withOpacity(0.1))),
      Container(width: 90, height: 90, decoration: BoxDecoration(borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(colors: [AppColors.orange, AppColors.orangeDark]),
          boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.32), blurRadius: 28, offset: const Offset(0, 10))]),
          child: const Center(child: Text('📍', style: TextStyle(fontSize: 44)))),
    ]);
  }

  Widget _buildContent() {
    return Column(children: [
      RichText(textAlign: TextAlign.center, text: const TextSpan(
        style: TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textDark, height: 1.5),
        children: [
          TextSpan(text: 'للحصول على '),
          TextSpan(text: 'تجربة أفضل', style: TextStyle(color: AppColors.purple)),
          TextSpan(text: '،\nيرجى السماح باستخدام موقعك'),
        ],
      )),
      const SizedBox(height: 12),
      const Text('يتم استخدام موقعك لإظهار الباقات والخدمات المتاحة في مكانك',
          textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: AppColors.muted, height: 1.8)),
      const SizedBox(height: 12),
      Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.purple.withOpacity(0.1))),
          child: const Text('⚙️ يمكنك تغيير هذا الخيار لاحقاً في الإعدادات', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark))),
    ]);
  }

  Widget _buildFeatures() {
    final feats = [
      {'emoji': '🏪', 'label': 'أقرب مغسلة'},
      {'emoji': '⚡', 'label': 'خدمة أسرع'},
      {'emoji': '💜', 'label': 'عروض حسب موقعك'},
    ];
    return Row(children: feats.map((f) => Expanded(child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 2))], border: Border.all(color: AppColors.purple.withOpacity(0.05))),
      child: Column(children: [
        Text(f['emoji']!, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 5),
        Text(f['label']!, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.textDark, height: 1.4)),
      ]),
    ))).toList());
  }

  Widget _buildButtons(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {},
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.purple, AppColors.purpleMid]), borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.28), blurRadius: 16, offset: const Offset(0, 5))]),
          child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('📍', style: TextStyle(fontSize: 16)),
            SizedBox(width: 8),
            Text('السماح باستخدام الموقع', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
          ]),
        ),
      ),
      const SizedBox(height: 10),
      GestureDetector(
        onTap: () {},
        child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 13), decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE0E0E0), width: 1.5), borderRadius: BorderRadius.circular(16)),
            child: const Center(child: Text('تخطي الآن', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted)))),
      ),
    ]);
  }
}

class _DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF72338E).withOpacity(0.35);
    for (double x = 0; x < size.width; x += 18) {
      for (double y = 0; y < size.height; y += 18) {
        canvas.drawCircle(Offset(x + 2, y + 2), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
