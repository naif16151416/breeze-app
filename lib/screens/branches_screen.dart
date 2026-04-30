import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class BranchesScreen extends StatelessWidget {
  const BranchesScreen({super.key});

  static final _branches = [
    {'name': 'بريز — النزهة', 'loc': 'موقع مغسلة النزهة', 'dist': '28 كم', 'rating': '4.8', 'open': true, 'emoji': '🏭', 'color1': 0xFF1a1a2e, 'color2': 0xFF2d2d4e},
    {'name': 'بريز — التخصصي', 'loc': 'موقع مغسلة التخصصي', 'dist': '23 كم', 'rating': '4.6', 'open': true, 'emoji': '🏗️', 'color1': 0xFF1a2a1a, 'color2': 0xFF2d3d2d},
    {'name': 'بريز — العليا', 'loc': 'موقع مغسلة العليا', 'dist': '37 كم', 'rating': '4.9', 'open': false, 'emoji': '🏢', 'color1': 0xFF2a1a1a, 'color2': 0xFF3d2d2d},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مغاسلنا'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Divider(height: 1, color: AppColors.border)),
        leading: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.purpleBg, shape: BoxShape.circle),
            child: const Icon(Icons.chevron_right, color: AppColors.purple, size: 20)),
        actions: const [Padding(padding: EdgeInsets.only(left: 14), child: Text('📍', style: TextStyle(fontSize: 20)))],
      ),
      body: Column(children: [
        const BreezeSearchBox(hint: 'ابحث عن فرع...'),
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          itemCount: _branches.length,
          itemBuilder: (_, i) => _branchCard(_branches[i]),
        )),
      ]),
    );
  }

  Widget _branchCard(Map<String, dynamic> branch) {
    final isOpen = branch['open'] as bool;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(children: [
        // Image section
        SizedBox(
          height: 120,
          child: Stack(children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(gradient: LinearGradient(
                colors: [Color(branch['color1'] as int), Color(branch['color2'] as int)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              )),
              child: Stack(children: [
                Container(color: AppColors.purple.withOpacity(0.7)),
                Center(child: Text(branch['emoji'] as String, style: const TextStyle(fontSize: 34))),
              ]),
            ),
            Positioned(top: 10, right: 10, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(16)),
              child: Text('📍 ${branch['dist']}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
            )),
            Positioned(top: 10, left: 10, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(8)),
              child: const Text('BREEZE', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w900, color: Colors.white)),
            )),
          ]),
        ),
        // Info section
        Padding(
          padding: const EdgeInsets.all(13),
          child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isOpen ? AppColors.greenBg : AppColors.redBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(isOpen ? 'مفتوح' : 'مغلق',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: isOpen ? const Color(0xFF2E7D32) : AppColors.red)),
              ),
              Text('⭐ ${branch['rating']}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.orange)),
            ]),
            const SizedBox(height: 6),
            Text(branch['name'] as String, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            const SizedBox(height: 3),
            Text('📍 ${branch['loc']}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: AppColors.muted)),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {},
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(12)),
                child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('🗺️', style: TextStyle(fontSize: 14)),
                  SizedBox(width: 6),
                  Text('لوكيشن المغسلة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
                ]),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
