import 'package:flutter/material.dart';

import '../home_colors.dart';

/// Light Material 3 bottom navigation bar with Home, Money, and You tabs.
class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: HomeColors.navBarBackground,
        border: Border(
          top: BorderSide(color: Color(0xFFE3E8F0), width: 0.8),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              _NavItem(
                label: 'Home',
                selected: selectedIndex == 0,
                onTap: () => onTap(0),
                iconBuilder: (selected) => Icon(
                  selected ? Icons.home_rounded : Icons.home_outlined,
                  size: 22,
                  color: selected
                      ? const Color(0xFF001D35)
                      : HomeColors.textSecondary,
                ),
              ),
              _NavItem(
                label: 'Money',
                selected: selectedIndex == 1,
                onTap: () => onTap(1),
                iconBuilder: (selected) => Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF001D35)
                          : HomeColors.textSecondary,
                      width: 1.6,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '₹',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? const Color(0xFF001D35)
                          : HomeColors.textSecondary,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
              _NavItem(
                label: 'You',
                selected: selectedIndex == 2,
                onTap: () => onTap(2),
                iconBuilder: (selected) => Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF7B8FA1), Color(0xFF3E4C59)],
                    ),
                    border: selected
                        ? Border.all(color: HomeColors.primaryBlue, width: 1.8)
                        : null,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.iconBuilder,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget Function(bool selected) iconBuilder;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 56,
              height: 30,
              decoration: BoxDecoration(
                color: selected
                    ? HomeColors.navPillSelected
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: iconBuilder(selected),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected
                    ? HomeColors.textPrimary
                    : HomeColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
