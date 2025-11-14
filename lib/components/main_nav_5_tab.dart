import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/globals/app_state.dart';

@NowaGenerated({'auto-width': 393.0, 'auto-height': 70.0})
class Main_Nav_5_Tab extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const Main_Nav_5_Tab({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;

  final void Function(int) onTap;

  @override
  State<Main_Nav_5_Tab> createState() {
    return _Main_Nav_5_TabState();
  }
}

@NowaGenerated()
class _Main_Nav_5_TabState extends State<Main_Nav_5_Tab> {
  void _onNavItemTapped(BuildContext context, int index) {
    if (index == widget.currentIndex) {
      return;
    }
    widget.onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final appState = AppState.of(context);
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8.0,
            offset: const Offset(0.0, -2.0),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 70.0,
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                label: appState.translate('tab_home'),
                index: 0,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.people_outline,
                selectedIcon: Icons.people,
                label: appState.translate('tab_experts'),
                index: 1,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.work_outline,
                selectedIcon: Icons.work,
                label: appState.translate('tab_job_board'),
                index: 2,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.store_outlined,
                selectedIcon: Icons.store,
                label: appState.translate('tab_shop'),
                index: 3,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.chat_bubble_outline,
                selectedIcon: Icons.chat_bubble,
                label: appState.translate('tab_chats'),
                index: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isSelected = widget.currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _onNavItemTapped(context, index),
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isSelected ? selectedIcon : icon,
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
                size: 24.0,
              ),
              const SizedBox(height: 4.0),
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 11.0,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
