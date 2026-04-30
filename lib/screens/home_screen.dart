import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _hours = 4, _minutes = 23, _seconds = 47;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _seconds--;
        if (_seconds < 0) { _seconds = 59; _minutes--; }
        if (_minutes < 0) { _minutes = 59; _hours--; }
        if (_hours < 0) { _hours = 4; _minutes = 59; _seconds = 59; }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHero(),
                  _buildServicesGrid(),
                  _buildFlashDeal(),
                  const SectionTitle('باقات التوفير'),
                  _buildPackages(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          BreezeBottomNav(activeIndex: _navIndex, onTap: (i) => setState(() => _navIndex = i)),
        ],
      ),
    );
  }

  // ── Hero ──────────────────────────────────
  Widget _buildHero() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.purple, AppColors.purpleMid, AppColors.purpleLight],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned(
              top: -30, left: -30,
              child: Container(width: 110, height: 110, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.06))),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Location pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                        child: Row(children: [
                          Container(width: 7, height: 7, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.orange)),
                          const SizedBox(width: 5),
                          const Text('المكتب ▾', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.purple)),
                        ]),
                      ),
                      // Gift pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(color: Colors.white.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text('🎁 هدية', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('GOOD\nLUCK',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white, height: 1, shadows: [Shadow(color: Colors.black26, offset: Offset(1, 1))])),
                        const SizedBox(height: 4),
                        Text('حظاً موفقاً 🌊', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.white.withOpacity(0.7))),
                      ]),
                      const Text('🧑‍✈️', style: TextStyle(fontSize: 54)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Services Grid ─────────────────────────
  Widget _buildServicesGrid() {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('الخدمات'),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Row(
              children: [
                Expanded(child: _serviceCard('✨', 'التلميع الداخلي', 'تنظيف عميق وتلميع الديكور', '٢٩٩ ﷼')),
                const SizedBox(width: 10),
                Expanded(child: _serviceCard('🫧', 'غسلة داخلي وخارجي', 'تنظيف شامل مع كنس المراتب', '٥٩.٩٥ ﷼')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _serviceCard(String emoji, String name, String desc, String price) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(width: 32, height: 32, decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(8)),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 15)))),
          const SizedBox(height: 7),
          Text(name, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          const SizedBox(height: 3),
          Text(desc, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted, height: 1.5)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(width: 22, height: 22, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.border)),
                  child: const Center(child: Text('‹', style: TextStyle(fontSize: 12, color: Colors.grey)))),
              Text(price, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.orange)),
            ],
          ),
        ],
      ),
    );
  }

  // ── Flash Deal ────────────────────────────
  Widget _buildFlashDeal() {
    String pad(int v) => v.toString().padLeft(2, '0');
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.2), blurRadius: 14, offset: const Offset(0, 4))]),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          // Dark section
          Container(
            decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1A0A2E), Color(0xFF3D1A6E)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('ينتهي خلال', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.white.withOpacity(0.6))),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)),
                        child: const Text('⚡ عرض اليوم', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w900, color: Colors.white))),
                  ],
                ),
                const SizedBox(height: 10),
                // Timer
                Row(
                  children: [
                    _timerBlock(pad(_seconds), 'ثانية'),
                    _timerSep(),
                    _timerBlock(pad(_minutes), 'دقيقة'),
                    _timerSep(),
                    _timerBlock(pad(_hours), 'ساعة'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.orange, foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child: const Text('احجز الآن', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800)),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      const Text('غسلة داخلي وخارجي', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w900, color: Colors.white)),
                      const SizedBox(height: 4),
                      Row(children: [
                        Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.orange.withOpacity(0.2), border: Border.all(color: AppColors.orange.withOpacity(0.4)), borderRadius: BorderRadius.circular(6)),
                            child: const Text('وفّر 40%', style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: AppColors.orange))),
                        const SizedBox(width: 6),
                        const Text('٣٥ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.orange)),
                        const SizedBox(width: 4),
                        const Text('٥٩.٩٥ ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white38, decoration: TextDecoration.lineThrough)),
                      ]),
                    ]),
                  ],
                ),
              ],
            ),
          ),
          // Progress section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              children: [
                Text.rich(TextSpan(children: [
                  const TextSpan(text: 'تبقى ', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
                  const TextSpan(text: '7', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                  const TextSpan(text: ' أماكن!', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: AppColors.muted)),
                ])),
                const SizedBox(width: 10),
                Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: 0.35, minHeight: 5, backgroundColor: const Color(0xFFF0F0F0),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.orange)))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _timerBlock(String num, String label) {
    return Column(children: [
      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), border: Border.all(color: Colors.white.withOpacity(0.15)), borderRadius: BorderRadius.circular(8)),
          constraints: const BoxConstraints(minWidth: 42),
          child: Text(num, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Cairo', fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white))),
      const SizedBox(height: 3),
      Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Colors.white.withOpacity(0.5))),
    ]);
  }

  Widget _timerSep() => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(':', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.orange)),
  );

  // ── Packages ──────────────────────────────
  Widget _buildPackages() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        children: [
          _packageItem('5+', '📅 4 أشهر', '5 غسلات + 5 مجاناً'),
          const SizedBox(height: 8),
          _packageItem('3+', '📅 3 أشهر', '3 غسلات + 2 مجاناً'),
        ],
      ),
    );
  }

  Widget _packageItem(String num, String period, String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          const Text('›', style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            PurpleChip(period),
            const SizedBox(height: 3),
            Text(title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          ])),
          const SizedBox(width: 8),
          Stack(clipBehavior: Clip.none, children: [
            Container(width: 50, height: 50, decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.purpleLight, AppColors.purple]), borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(num, style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)))),
            Positioned(top: -6, right: -6, child: Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(6)),
                child: const Text('مجانا', style: TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w700, color: Colors.white)))),
          ]),
        ],
      ),
    );
  }
}
