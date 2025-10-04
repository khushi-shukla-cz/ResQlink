import 'package:flutter/material.dart';
import '../core/app_export.dart';

class CommonBottomAppBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CommonBottomAppBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 8,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              index: 0,
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
              label: 'Home',
              context: context,
            ),
            _buildNavItem(
              index: 1,
              icon: Icons.map_outlined,
              selectedIcon: Icons.map,
              label: 'Map',
              context: context,
            ),
            _buildNavItem(
              index: 2,
              icon: Icons.people_outline,
              selectedIcon: Icons.people,
              label: 'People',
              context: context,
            ),
            _buildNavItem(
              index: 3,
              icon: Icons.settings_outlined,
              selectedIcon: Icons.settings,
              label: 'Settings',
              context: context,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required BuildContext context,
  }) {
    final isSelected = currentIndex == index;
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected ? theme.primaryColor : theme.unselectedWidgetColor,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? theme.primaryColor : theme.unselectedWidgetColor,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}