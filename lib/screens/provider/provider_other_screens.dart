import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ═══════════════════════════════════════════
// LIVE TRACKING SCREEN
// ═══════════════════════════════════════════
class ProviderLiveTrackingScreen extends StatelessWidget {
  const ProviderLiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Expanded(child: SingleChildScrollView(child: Column(children: [
          _buildMap(),
          _buildOrderCard(),
          _buildSteps(),
          const SizedBox(height: 8),
        ]))),
        _buildActionButtons(),
        _buildCancelButton(),
        const SizedBox(height: 8),
      ]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildMap() {
    return SizedBox(height: 220, child: Stack(children: [
      // Map background
      Container(color: const Color(0xFFE8F0E8)),
      // Grid roads
      Positioned(left: 0, right: 0, top: 65, child: Container(height: 9, color: Colors.white.withOpacity(0.6))),
      Positioned(left: 0, right: 0, top: 136, child: Container(height: 9, color: Colors.white.withOpacity(0.6))),
      Positioned(top: 0, bottom: 0, left: 78, child: Container(width: 9, color: Colors.white.withOpacity(0.6))),
      Positioned(top: 0, bottom: 0, left: 186, child: Container(width: 9, color: Colors.white.withOpacity(0.6))),
      // Blocks
      Positioned(top: 5, left: 5, child: Container(width: 68, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 5, left: 88, child: Container(width: 90, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 5, left: 196, child: Container(width: 55, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 74, left: 5, child: Container(width: 68, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 74, left: 88, child: Container(width: 90, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 74, left: 196, child: Container(width: 55, height: 56, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 145, left: 5, child: Container(width: 68, height: 70, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 145, left: 88, child: Container(width: 90, height: 70, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      Positioned(top: 145, left: 196, child: Container(width: 55, height: 70, decoration: BoxDecoration(color: const Color(0xFFD4DDD4), borderRadius: BorderRadius.circular(4)))),
      // Route
      CustomPaint(size: const Size(double.infinity, 220), painter: _RoutePainter()),
      // Driver pin
      Positioned(left: 50, top: 145, child: Column(children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(18)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF22C55E))),
              const SizedBox(width: 4),
              const Text('Ahmed · Live', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white)),
            ])),
        CustomPaint(size: const Size(10, 8), painter: _TailPainter(AppColors.purple)),
      ])),
      // Dest pin
      Positioned(left: 175, top: 48, child: Column(children: [
        Container(width: 24, height: 24, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: Colors.white, width: 2.5)),
            child: const Center(child: Text('C', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white)))),
        CustomPaint(size: const Size(8, 6), painter: _TailPainter(AppColors.orange)),
      ])),
      // Top bar
      Positioned(top: 10, left: 10, right: 10, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(9)),
            child: const Text('#4730144', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white))),
        // Battery card
        Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(9), border: Border.all(color: const Color(0xFFDDDDDD))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              _batteryIcon(0.55),
              const SizedBox(width: 5),
              const Text('55%', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFFE69200))),
              const SizedBox(width: 4),
              const Text('4G · GPS', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF555555))),
            ])),
      ])),
      // ETA card
      Positioned(bottom: 10, left: 10, right: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFDDDDDD))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('ETA', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted, fontWeight: FontWeight.w600)),
              const Text('12 min', style: TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.purple)),
              const Text('Al-Nuzha', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
            ]),
            Column(children: [
              const Text('3.2 km', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.textDark)),
              const Text('remaining', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
            ]),
            GestureDetector(onTap: () {}, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(9)),
                child: const Text('▶ Navigate', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white)))),
          ]))),
    ]));
  }

  Widget _batteryIcon(double level) {
    Color fillColor = level > 0.5 ? AppColors.green : (level > 0.2 ? AppColors.orange : AppColors.red);
    return Row(children: [
      Container(width: 22, height: 12, decoration: BoxDecoration(border: Border.all(color: const Color(0xFF333333), width: 1.5), borderRadius: BorderRadius.circular(3)),
          child: Padding(padding: const EdgeInsets.all(1), child: Row(children: [
            Container(width: 22 * level - 4, height: double.infinity, decoration: BoxDecoration(color: fillColor, borderRadius: BorderRadius.circular(1))),
          ]))),
      Container(width: 3, height: 6, decoration: BoxDecoration(color: const Color(0xFF333333), borderRadius: const BorderRadius.horizontal(right: Radius.circular(2)))),
    ]);
  }

  Widget _buildOrderCard() {
    return Container(color: Colors.white, padding: const EdgeInsets.all(12), child: Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4), decoration: BoxDecoration(color: AppColors.greenBg, borderRadius: BorderRadius.circular(20)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.green)),
              const SizedBox(width: 4),
              const Text('In Progress', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.green)),
            ])),
        const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('#4730144', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark)),
          Text('Today · 9:00 AM', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
        ]),
      ]),
      const SizedBox(height: 10),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(border: Border.all(color: const Color(0xFF333333), width: 1.5), borderRadius: BorderRadius.circular(5)),
            child: const Text('740', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark))),
        Row(children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.directions_car, color: Colors.grey, size: 20)),
          const SizedBox(width: 8),
          const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('Tahoe — Chevrolet', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            Text('Al-Nuzha · 3.2 km', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: AppColors.muted)),
          ]),
        ]),
      ]),
    ]));
  }

  Widget _buildSteps() {
    final steps = [
      {'label': 'Accepted', 'state': 'done'},
      {'label': 'On the Way', 'state': 'active'},
      {'label': 'Arrived', 'state': 'upcoming'},
      {'label': 'Done', 'state': 'upcoming'},
    ];
    return Container(color: Colors.white, padding: const EdgeInsets.all(12), margin: const EdgeInsets.only(top: 4),
        child: Row(children: [
          for (int i = 0; i < steps.length; i++) ...[
            Expanded(child: Column(children: [
              _stepCircle(steps[i]['state']!),
              const SizedBox(height: 4),
              Text(steps[i]['label']!, textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Cairo', fontSize: 7.5, fontWeight: FontWeight.w700,
                  color: steps[i]['state'] == 'done' ? AppColors.purple : (steps[i]['state'] == 'active' ? AppColors.orange : AppColors.muted))),
            ])),
            if (i < steps.length - 1) Expanded(child: Container(height: 2, margin: const EdgeInsets.only(bottom: 18), color: steps[i]['state'] == 'done' ? AppColors.purple : AppColors.border)),
          ],
        ]));
  }

  Widget _stepCircle(String state) {
    Color bg; Widget icon;
    if (state == 'done') { bg = AppColors.purple; icon = const Icon(Icons.check, color: Colors.white, size: 13); }
    else if (state == 'active') { bg = AppColors.orange; icon = const Icon(Icons.play_arrow, color: Colors.white, size: 13); }
    else { bg = const Color(0xFFF0F0F0); icon = const Icon(Icons.circle_outlined, color: Colors.grey, size: 11); }
    return Container(width: 28, height: 28, decoration: BoxDecoration(shape: BoxShape.circle, color: bg), child: Center(child: icon));
  }

  Widget _buildActionButtons() {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Row(children: [
      Expanded(flex: 2, child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.location_on, size: 16), label: const Text("I've Arrived", style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800)),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.purple, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 13), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))))),
      const SizedBox(width: 8),
      Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.call, size: 16), label: const Text('Call', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800)),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.greenBg, foregroundColor: AppColors.green, padding: const EdgeInsets.symmetric(vertical: 13), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))))),
    ]));
  }

  Widget _buildCancelButton() {
    return Padding(padding: const EdgeInsets.fromLTRB(12, 8, 12, 0), child: GestureDetector(onTap: () {},
        child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 11), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13), border: Border.all(color: AppColors.redBg)),
            child: const Center(child: Text('✕ Cancel Order', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.red))))));
  }

  Widget _buildBottomNav() {
    return Container(decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
        child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _ni(Icons.person_outline, 'Account', false),
              _ni(Icons.bar_chart_outlined, 'Earnings', false),
              _ni(Icons.card_giftcard_outlined, 'B2b', false),
              _ni(Icons.calendar_today_outlined, 'Bookings', false),
              _ni(Icons.home, 'Home', true),
            ]))));
  }

  Widget _ni(IconData icon, String label, bool active) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppColors.orange : Colors.grey, size: 22),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: active ? AppColors.orange : Colors.grey)),
  ]);
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.purple.withOpacity(0.7)..strokeWidth = 2.5..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
    final path = Path()..moveTo(55, 160)..lineTo(55, 95)..lineTo(188, 95)..lineTo(188, 52);
    final dashPaint = Paint()..color = AppColors.purple.withOpacity(0.7)..strokeWidth = 2.5..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    _drawDashedPath(canvas, path, dashPaint, 6, 4);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint, double dashLen, double gapLen) {
    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0;
      while (distance < metric.length) {
        final start = distance;
        final end = (distance + dashLen).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(start, end), paint);
        distance += dashLen + gapLen;
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _TailPainter extends CustomPainter {
  final Color color;
  _TailPainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()..moveTo(0, 0)..lineTo(size.width, 0)..lineTo(size.width / 2, size.height)..close();
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(_) => false;
}


// ═══════════════════════════════════════════
// EARNINGS SCREEN
// ═══════════════════════════════════════════
class ProviderEarningsScreen extends StatefulWidget {
  const ProviderEarningsScreen({super.key});
  @override
  State<ProviderEarningsScreen> createState() => _ProviderEarningsScreenState();
}

class _ProviderEarningsScreenState extends State<ProviderEarningsScreen> {
  int _periodIndex = 1; // Week selected
  final _periods = ['Day', 'Week', 'Month'];
  final _barData = [
    {'day': 'Mon', 'val': 120, 'pct': 0.45},
    {'day': 'Tue', 'val': 95, 'pct': 0.36},
    {'day': 'Wed', 'val': 210, 'pct': 0.79},
    {'day': 'Thu', 'val': 180, 'pct': 0.68},
    {'day': 'Fri', 'val': 265, 'pct': 1.0},
    {'day': 'Today', 'val': 247, 'pct': 0.93, 'isToday': true},
    {'day': 'Sun', 'val': 0, 'pct': 0.04, 'isEmpty': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      body: Column(children: [
        _buildHeader(),
        Expanded(child: SingleChildScrollView(child: Column(children: [
          _buildChart(),
          _buildStatsGrid(),
          _buildTransactions(),
          const SizedBox(height: 16),
        ]))),
      ]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 18), child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: _periods.asMap().entries.map((e) => GestureDetector(
            onTap: () => setState(() => _periodIndex = e.key),
            child: Container(margin: const EdgeInsets.only(right: 4), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: _periodIndex == e.key ? Colors.white.withOpacity(0.25) : Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                child: Text(e.value, style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: _periodIndex == e.key ? Colors.white : Colors.white60))),
          )).toList()),
          const Text('Earnings', style: TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
        ]),
        const SizedBox(height: 14),
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withOpacity(0.15))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('Total this week', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white.withOpacity(0.65), fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Row(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                Text('﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 14, color: Colors.white.withOpacity(0.7))),
                const SizedBox(width: 4),
                const Text('1,247', style: TextStyle(fontFamily: 'Cairo', fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white, height: 1)),
              ]),
              Text('Last week: 980 ﷼  ↑ 27%', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.55))),
              const SizedBox(height: 10),
              Row(children: [
                _balStat('18', 'Orders completed'),
                const SizedBox(width: 8),
                _balStat('4.9 ★', 'Avg. rating'),
              ]),
              const SizedBox(height: 10),
              GestureDetector(onTap: () {}, child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 11), decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)),
                  child: const Center(child: Text('Withdraw Balance', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white))))),
            ])),
      ]))),
    );
  }

  Widget _balStat(String n, String l) => Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white.withOpacity(0.12))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(n, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
        Text(l, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Colors.white.withOpacity(0.6))),
      ])));

  Widget _buildChart() {
    return Container(margin: const EdgeInsets.all(12), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            RichText(text: const TextSpan(children: [TextSpan(text: 'Avg: ', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: AppColors.muted)), TextSpan(text: '178 ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.green))])),
            const Text('Daily breakdown', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
          ]),
          const SizedBox(height: 14),
          SizedBox(height: 100, child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: _barData.map((d) {
            final isToday = d['isToday'] == true;
            final isEmpty = d['isEmpty'] == true;
            final pct = (d['pct'] as double);
            return Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
              Text(isEmpty ? '—' : '${d['val']}', style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w800, color: isEmpty ? const Color(0xFFDDDDDD) : AppColors.textDark)),
              const SizedBox(height: 3),
              Expanded(child: Align(alignment: Alignment.bottomCenter, child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: double.infinity,
                  height: (80 * pct).clamp(3.0, 80.0),
                  decoration: BoxDecoration(color: isToday ? AppColors.orange : (pct > 0.6 ? AppColors.purpleLight : const Color(0xFFE8E0F0)), borderRadius: const BorderRadius.vertical(top: Radius.circular(5)))))),
              const SizedBox(height: 4),
              Text(d['day'] as String, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: isToday ? FontWeight.w800 : FontWeight.w600, color: isToday ? AppColors.orange : AppColors.muted)),
            ]));
          }).toList())),
        ]));
  }

  Widget _buildStatsGrid() {
    final stats = [
      {'icon': Icons.directions_car_outlined, 'n': '18', 'l': 'Washes done', 'chg': '↑ +4 vs last week', 'bg': AppColors.purpleBg, 'ic': AppColors.purple},
      {'icon': Icons.monetization_on_outlined, 'n': '69 ﷼', 'l': 'Avg. per order', 'chg': '↑ +12%', 'bg': const Color(0xFFFFF4D6), 'ic': AppColors.orange},
      {'icon': Icons.star_outline, 'n': '85 ﷼', 'l': 'Tips received', 'chg': '↑ +3 tips', 'bg': AppColors.greenBg, 'ic': AppColors.green},
      {'icon': Icons.emoji_events_outlined, 'n': '120 ﷼', 'l': 'Bonus earned', 'chg': '↑ Top performer', 'bg': const Color(0xFFE6F1FB), 'ic': const Color(0xFF185FA5)},
    ];
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: GridView.count(crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 1.6,
        children: stats.map((s) => Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Container(width: 32, height: 32, decoration: BoxDecoration(color: s['bg'] as Color, borderRadius: BorderRadius.circular(9)), child: Icon(s['icon'] as IconData, color: s['ic'] as Color, size: 16)),
              const SizedBox(height: 6),
              Text(s['n'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.textDark)),
              Text(s['l'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
              Text(s['chg'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.green)),
            ]))).toList()));
  }

  Widget _buildTransactions() {
    final txs = [
      {'ico': Icons.directions_car, 'bg': AppColors.purpleBg, 'ic': AppColors.purple, 'name': 'Full Wash — Tahoe', 'date': 'Today · 9:00 AM', 'amt': '+59.95 ﷼', 'clr': AppColors.green},
      {'ico': Icons.star, 'bg': AppColors.greenBg, 'ic': AppColors.green, 'name': 'Tip — Patrol', 'date': 'Today · 7:30 AM', 'amt': '+15.00 ﷼', 'clr': AppColors.green},
      {'ico': Icons.emoji_events, 'bg': const Color(0xFFFFF4D6), 'ic': AppColors.orange, 'name': 'Top performer bonus', 'date': 'Yesterday', 'amt': '+120.00 ﷼', 'clr': AppColors.orange},
      {'ico': Icons.directions_car, 'bg': AppColors.purpleBg, 'ic': AppColors.purple, 'name': 'Interior Polish — LX 570', 'date': 'Yesterday · 2:00 PM', 'amt': '+299.00 ﷼', 'clr': AppColors.green},
    ];
    return Container(margin: const EdgeInsets.fromLTRB(12, 12, 12, 0), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
        child: Column(children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            GestureDetector(onTap: () {}, child: const Text('See all ›', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.purple))),
            const Text('Recent transactions', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
          ])),
          const Divider(height: 1, color: AppColors.border),
          ...txs.map((t) => Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(t['amt'] as String, style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: t['clr'] as Color)),
                Row(children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(t['name'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                    Text(t['date'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
                  ]),
                  const SizedBox(width: 10),
                  Container(width: 34, height: 34, decoration: BoxDecoration(color: t['bg'] as Color, borderRadius: BorderRadius.circular(10)), child: Icon(t['ico'] as IconData, color: t['ic'] as Color, size: 17)),
                ]),
              ]))),
        ]));
  }

  Widget _buildBottomNav() {
    return Container(decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
        child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _ni(Icons.person_outline, 'Account', false),
              _ni(Icons.bar_chart, 'Earnings', true),
              _ni(Icons.card_giftcard_outlined, 'B2b', false),
              _ni(Icons.calendar_today_outlined, 'Bookings', false),
              _ni(Icons.home_outlined, 'Home', false),
            ]))));
  }

  Widget _ni(IconData icon, String label, bool active) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppColors.orange : Colors.grey, size: 22),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: active ? AppColors.orange : Colors.grey)),
  ]);
}


// ═══════════════════════════════════════════
// ACCOUNT SCREEN
// ═══════════════════════════════════════════
class ProviderAccountScreen extends StatefulWidget {
  const ProviderAccountScreen({super.key});
  @override
  State<ProviderAccountScreen> createState() => _ProviderAccountScreenState();
}

class _ProviderAccountScreenState extends State<ProviderAccountScreen> {
  int _selectedLang = 0;
  final _langs = ['العربية', 'English', 'اردو', 'हिन्दी', 'বাংলা'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My account', style: TextStyle(fontFamily: 'Cairo', fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.textDark)),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
      ),
      body: Column(children: [
        const SizedBox(height: 16),
        // Language list
        Container(margin: const EdgeInsets.symmetric(horizontal: 16), decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.hardEdge,
            child: Column(children: [
              ..._langs.asMap().entries.map((e) => _langRow(e.key, e.value)),
              _logoutRow(),
            ])),
      ]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _langRow(int index, String name) {
    final isSelected = _selectedLang == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedLang = index),
      child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), decoration: BoxDecoration(color: isSelected ? AppColors.purpleBg : Colors.white, border: const Border(bottom: BorderSide(color: AppColors.border))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            isSelected
                ? Container(width: 20, height: 20, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.purple), child: const Icon(Icons.check, color: Colors.white, size: 12))
                : const Icon(Icons.chevron_right, color: Color(0xFFCCCCCC), size: 18),
            Row(children: [
              Text(name, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(width: 10),
              Container(width: 30, height: 30, decoration: BoxDecoration(color: isSelected ? AppColors.purple : const Color(0xFFF0E8F8), borderRadius: BorderRadius.circular(8)),
                  child: Icon(Icons.language, color: isSelected ? Colors.white : AppColors.purple, size: 16)),
            ]),
          ])),
    );
  }

  Widget _logoutRow() {
    return GestureDetector(
      onTap: () {},
      child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), color: Colors.white,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Icon(Icons.chevron_right, color: Color(0xFFCCCCCC), size: 18),
            Row(children: [
              const Text('Log out', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.red)),
              const SizedBox(width: 10),
              Container(width: 30, height: 30, decoration: BoxDecoration(color: AppColors.redBg, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.logout, color: AppColors.red, size: 16)),
            ]),
          ])),
    );
  }

  Widget _buildBottomNav() {
    return Container(decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
        child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _ni(Icons.person, 'Account', true),
              _ni(Icons.bar_chart_outlined, 'Earnings', false),
              _ni(Icons.card_giftcard_outlined, 'B2b', false),
              _ni(Icons.calendar_today_outlined, 'Bookings', false),
              _ni(Icons.home_outlined, 'Home', false),
            ]))));
  }

  Widget _ni(IconData icon, String label, bool active) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppColors.orange : Colors.grey, size: 22),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: active ? AppColors.orange : Colors.grey)),
  ]);
}
