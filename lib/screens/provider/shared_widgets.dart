import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// ─────────────────────────────────────────
/// BOTTOM NAV BAR
/// ─────────────────────────────────────────
class BreezeBottomNav extends StatelessWidget {
  final int activeIndex; // 0=home,1=bookings,2=gifts,3=profile
  final ValueChanged<int> onTap;

  const BreezeBottomNav({super.key, required this.activeIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: '🏠', label: 'الرئيسية', index: 0),
      _NavItem(icon: '📅', label: 'الحجوزات', index: 1),
      _NavItem(icon: '🎁', label: 'الهدايا', index: 2),
      _NavItem(icon: '👤', label: 'حسابي', index: 3),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.map((item) => _buildNavItem(item)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(_NavItem item) {
    final isActive = item.index == activeIndex;
    return GestureDetector(
      onTap: () => onTap(item.index),
      child: isActive
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.orange, AppColors.orangeDark]),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 3))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(item.icon, style: const TextStyle(fontSize: 16)),
                  Text(item.label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w700, color: Colors.white)),
                ],
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.icon, style: const TextStyle(fontSize: 16)),
                Text(item.label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 7, fontWeight: FontWeight.w600, color: AppColors.muted)),
              ],
            ),
    );
  }
}

class _NavItem {
  final String icon, label;
  final int index;
  _NavItem({required this.icon, required this.label, required this.index});
}

/// ─────────────────────────────────────────
/// GRADIENT BUTTON
/// ─────────────────────────────────────────
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final List<Color> colors;
  final double fontSize;
  final EdgeInsets padding;
  final BorderRadius? borderRadius;
  final String? leadingEmoji;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.colors = const [AppColors.purple, AppColors.purpleMid],
    this.fontSize = 13,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
    this.borderRadius,
    this.leadingEmoji,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: borderRadius ?? BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: colors.first.withOpacity(0.28), blurRadius: 16, offset: const Offset(0, 5))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingEmoji != null) ...[Text(leadingEmoji!, style: const TextStyle(fontSize: 16)), const SizedBox(width: 6)],
            Text(label, style: TextStyle(fontFamily: 'Cairo', fontSize: fontSize, fontWeight: FontWeight.w800, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────
/// PURPLE CHIP / TAG
/// ─────────────────────────────────────────
class PurpleChip extends StatelessWidget {
  final String label;
  const PurpleChip(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: AppColors.purpleBg, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.purple)),
    );
  }
}

/// ─────────────────────────────────────────
/// STATUS BADGE
/// ─────────────────────────────────────────
enum BookingStatus { active, pending, done, cancelled }

class StatusBadge extends StatelessWidget {
  final BookingStatus status;

  const StatusBadge(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final data = _statusData();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: data['bg'] as Color, borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: data['dot'] as Color)),
          const SizedBox(width: 4),
          Text(data['label'] as String,
              style: TextStyle(fontFamily: 'Cairo', fontSize: 8, fontWeight: FontWeight.w700, color: data['text'] as Color)),
        ],
      ),
    );
  }

  Map<String, dynamic> _statusData() {
    switch (status) {
      case BookingStatus.active:
        return {'bg': AppColors.purpleBg, 'dot': AppColors.purple, 'text': AppColors.purple, 'label': 'جاري الآن'};
      case BookingStatus.pending:
        return {'bg': const Color(0xFFFFF4E0), 'dot': AppColors.orange, 'text': AppColors.orange, 'label': 'قيد الانتظار'};
      case BookingStatus.done:
        return {'bg': AppColors.greenBg, 'dot': const Color(0xFF2E7D32), 'text': const Color(0xFF2E7D32), 'label': 'مكتملة'};
      case BookingStatus.cancelled:
        return {'bg': AppColors.redBg, 'dot': AppColors.red, 'text': AppColors.red, 'label': 'ملغاة'};
    }
  }
}

/// ─────────────────────────────────────────
/// SEARCH BOX
/// ─────────────────────────────────────────
class BreezeSearchBox extends StatelessWidget {
  final String hint;
  const BreezeSearchBox({super.key, this.hint = 'ابحث...'});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.purpleBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Text('🔍', style: TextStyle(fontSize: 14)),
          const SizedBox(width: 8),
          Text(hint, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: AppColors.muted)),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────
/// SECTION TITLE
/// ─────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Text(title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textDark)),
    );
  }
}
