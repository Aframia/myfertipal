import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// App-wide bottom navigation with a raised center "add" button,
/// matching the design's Home / Journey / (+) / Learn / Profile layout.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback? onAddTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    this.onAddTap,
  });

  static const _items = [
    _NavItemData(icon: Icons.home_rounded, outlineIcon: Icons.home_outlined, label: 'Home'),
    _NavItemData(icon: Icons.eco_rounded, outlineIcon: Icons.eco_outlined, label: 'Journey'),
    _NavItemData(icon: Icons.add, outlineIcon: Icons.add, label: ''),
    _NavItemData(icon: Icons.menu_book_rounded, outlineIcon: Icons.menu_book_outlined, label: 'Learn'),
    _NavItemData(icon: Icons.person_rounded, outlineIcon: Icons.person_outline_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_items.length, (index) {
            final item = _items[index];
            final isCenter = index == 2;
            if (isCenter) {
              return _CenterAddButton(onTap: onAddTap);
            }
            final selected = index == currentIndex;
            return _NavItem(
              data: item,
              selected: selected,
              onTap: () => onTabSelected(index),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItemData {
  final IconData icon;
  final IconData outlineIcon;
  final String label;
  const _NavItemData({required this.icon, required this.outlineIcon, required this.label});
}

class _NavItem extends StatelessWidget {
  final _NavItemData data;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({required this.data, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textTertiary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(selected ? data.icon : data.outlineIcon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(
                data.label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenterAddButton extends StatelessWidget {
  final VoidCallback? onTap;
  const _CenterAddButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryDark,
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}