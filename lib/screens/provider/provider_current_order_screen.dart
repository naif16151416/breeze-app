import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProviderCurrentOrderScreen extends StatefulWidget {
  const ProviderCurrentOrderScreen({super.key});
  @override
  State<ProviderCurrentOrderScreen> createState() => _ProviderCurrentOrderScreenState();
}

class _ProviderCurrentOrderScreenState extends State<ProviderCurrentOrderScreen> {
  final List<bool> _photos = [true, false, false, false]; // front uploaded, rest not
  final List<bool> _checklist = [true, true, true, true, true]; // all done
  final _photoLabels = ['Front', 'Back', 'Right', 'Left'];
  final _checkItems = ['Check car before washing', 'Clean the trunk', 'Clean the glass', 'Clean the body', 'Clean the tires'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FC),
      body: Column(children: [
        _buildHeader(),
        Expanded(child: SingleChildScrollView(child: Column(children: [
          _buildSteps(),
          _buildOrderDetails(),
          _buildPhotoSection(),
          _buildChecklist(),
          const SizedBox(height: 8),
        ]))),
        _buildSlideButton(),
        const SizedBox(height: 8),
      ]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.purple, AppColors.purpleMid], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: SafeArea(bottom: false, child: Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 18), child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: AppColors.green.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 7, height: 7, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)),
                const SizedBox(width: 4),
                const Text('On the Way', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w800, color: Colors.white)),
              ])),
          const Text('Current Order', style: TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
          Stack(children: [
            const Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
            Positioned(top: 0, right: 0, child: Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.orange, border: Border.all(color: AppColors.purpleMid, width: 1.5)))),
          ]),
        ]),
        const SizedBox(height: 8),
        const Align(alignment: Alignment.centerRight, child: Text('Order #BR-2847', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.white60))),
      ]))),
    );
  }

  Widget _buildSteps() {
    final steps = [
      {'label': 'Accepted', 'state': 'done'},
      {'label': 'On the Way', 'state': 'active'},
      {'label': 'Arrived', 'state': 'upcoming'},
      {'label': 'Done', 'state': 'upcoming'},
    ];
    return Container(color: Colors.white, padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      const Text('Order progress', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.textDark)),
      const SizedBox(height: 12),
      Row(children: [
        for (int i = 0; i < steps.length; i++) ...[
          Expanded(child: Column(children: [
            _stepCircle(steps[i]['state']!),
            const SizedBox(height: 4),
            Text(steps[i]['label']!, textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700,
                color: steps[i]['state'] == 'done' ? AppColors.purple : (steps[i]['state'] == 'active' ? AppColors.orange : AppColors.muted))),
          ])),
          if (i < steps.length - 1) Expanded(child: Container(height: 2, margin: const EdgeInsets.only(bottom: 18), color: steps[i]['state'] == 'done' ? AppColors.purple : AppColors.border)),
        ],
      ]),
    ]));
  }

  Widget _stepCircle(String state) {
    Color bg; Widget icon;
    if (state == 'done') { bg = AppColors.purple; icon = const Icon(Icons.check, color: Colors.white, size: 14); }
    else if (state == 'active') { bg = AppColors.orange; icon = const Icon(Icons.play_arrow, color: Colors.white, size: 14); }
    else { bg = const Color(0xFFF0F0F0); icon = const Icon(Icons.circle_outlined, color: Colors.grey, size: 12); }
    return Container(width: 30, height: 30, decoration: BoxDecoration(shape: BoxShape.circle, color: bg), child: Center(child: icon));
  }

  Widget _buildOrderDetails() {
    return Container(color: Colors.white, margin: const EdgeInsets.only(top: 4),
        child: Column(children: [
          _detailRow('Service', child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(6)), child: const Text('Full Wash (In & Out)', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.purple)))),
          _detailRow('Car', text: 'Tahoe — Chevrolet'),
          _detailRow('Plate', child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(border: Border.all(color: const Color(0xFF333333), width: 1.5), borderRadius: BorderRadius.circular(5)), child: const Text('740', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.textDark)))),
          _detailRow('Location', text: 'Al-Nuzha — Riyadh'),
          _detailRow('Status', child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.greenBg, borderRadius: BorderRadius.circular(8)), child: Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 5, height: 5, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.green)), const SizedBox(width: 4), const Text('Accepted', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.green))]))),
          _detailRow('Amount', child: const Text('59.95 ﷼', style: TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.purple))),
        ]));
  }

  Widget _detailRow(String label, {String? text, Widget? child}) {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          child ?? Text(text ?? '', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: AppColors.muted)),
        ]));
  }

  Widget _buildPhotoSection() {
    final uploaded = _photos.where((p) => p).length;
    return Container(color: Colors.white, margin: const EdgeInsets.only(top: 4), child: Column(children: [
      Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('$uploaded / 4', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.purple)),
        const Text('Car photos — checkpoint', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
      ])),
      const Divider(height: 1, color: AppColors.border),
      Padding(padding: const EdgeInsets.all(12), child: GridView.count(crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 1,
          children: List.generate(4, (i) => GestureDetector(
            onTap: () => setState(() => _photos[i] = !_photos[i]),
            child: Container(decoration: BoxDecoration(color: _photos[i] ? AppColors.greenBg : AppColors.purpleBg, borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _photos[i] ? AppColors.green : AppColors.purpleLight, width: 1.5, style: _photos[i] ? BorderStyle.solid : BorderStyle.solid)),
                child: Stack(children: [
                  if (_photos[i]) Positioned(top: 5, left: 5, child: Container(width: 16, height: 16, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.green), child: const Icon(Icons.check, color: Colors.white, size: 10))),
                  Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 30, height: 30, decoration: BoxDecoration(color: _photos[i] ? AppColors.green.withOpacity(0.15) : AppColors.purple.withOpacity(0.12), borderRadius: BorderRadius.circular(9)),
                        child: Icon(Icons.camera_alt_outlined, color: _photos[i] ? AppColors.green : AppColors.purpleLight, size: 16)),
                    const SizedBox(height: 5),
                    Text(_photoLabels[i], style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: _photos[i] ? AppColors.green : AppColors.purpleLight)),
                    Text(_photos[i] ? '✓ Done' : 'Upload', style: TextStyle(fontFamily: 'Cairo', fontSize: 8, color: _photos[i] ? AppColors.green : AppColors.purpleLight)),
                  ])),
                ])),
          )))),
    ]));
  }

  Widget _buildChecklist() {
    final done = _checklist.where((c) => c).length;
    return Container(color: Colors.white, margin: const EdgeInsets.only(top: 4), child: Column(children: [
      Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(width: 20, height: 20, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF22C55E)), child: const Icon(Icons.check, color: Colors.white, size: 12)),
        Text('Outside ($done/${_checklist.length})', style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.textDark)),
      ])),
      const Divider(height: 1, color: AppColors.border),
      ...List.generate(_checklist.length, (i) => GestureDetector(
        onTap: () => setState(() => _checklist[i] = !_checklist[i]),
        child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
            child: Row(children: [
              Container(width: 22, height: 22, decoration: BoxDecoration(color: _checklist[i] ? AppColors.orange : const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(6),
                  border: _checklist[i] ? null : Border.all(color: AppColors.border, width: 1.5)),
                  child: _checklist[i] ? const Icon(Icons.check, color: Colors.white, size: 12) : null),
              const SizedBox(width: 10),
              Expanded(child: Text(_checkItems[i], style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDark, decoration: _checklist[i] ? TextDecoration.lineThrough : null, decorationColor: AppColors.muted))),
            ])),
      )),
    ]));
  }

  Widget _buildSlideButton() {
    return Container(margin: const EdgeInsets.symmetric(horizontal: 12), height: 50, decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(40)),
        child: Row(children: [
          Container(width: 44, height: 44, margin: const EdgeInsets.all(3), decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.28)), child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18)),
          const Expanded(child: Center(child: Text('Loading...', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white70)))),
        ]));
  }

  Widget _buildBottomNav() {
    return Container(decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
        child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _navItem(Icons.person_outline, 'Account', false),
              _navItem(Icons.bar_chart_outlined, 'Earnings', false),
              _navItem(Icons.card_giftcard_outlined, 'B2b', false),
              _navItem(Icons.calendar_today_outlined, 'Bookings', false),
              _navItem(Icons.home, 'Home', true),
            ]))));
  }

  Widget _navItem(IconData icon, String label, bool active) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: active ? AppColors.orange : Colors.grey, size: 22),
    const SizedBox(height: 2),
    Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: active ? AppColors.orange : Colors.grey)),
  ]);
}
