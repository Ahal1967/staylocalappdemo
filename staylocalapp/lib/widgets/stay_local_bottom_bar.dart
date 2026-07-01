import 'dart:ui';
import 'package:flutter/material.dart';

class StayLocalBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const StayLocalBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.75),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Row(
              children: [
                _item(
                  index: 0,
                  icon: Icons.explore_outlined,
                  activeIcon: Icons.explore_rounded,
                  label: 'Explore',
                ),
                _item(
                  index: 1,
                  icon: Icons.favorite_border_rounded,
                  activeIcon: Icons.favorite_rounded,
                  label: 'Favorit',
                ),
                _item(
                  index: 2,
                  icon: Icons.history_rounded,
                  activeIcon: Icons.history_rounded,
                  label: 'Riwayat',
                ),
                _item(
                  index: 3,
                  icon: Icons.star_border_rounded,
                  activeIcon: Icons.star_rounded,
                  label: 'Review',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFEAF2FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                transform: Matrix4.translationValues(0, selected ? -2 : 0, 0),
                child: Icon(
                  selected ? activeIcon : icon,
                  size: 26,
                  color: selected ? const Color(0xFF2F80ED) : const Color(0xFF667085),
                ),
              ),
              const SizedBox(height: 5),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 260),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? const Color(0xFF2F80ED) : const Color(0xFF667085),
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}