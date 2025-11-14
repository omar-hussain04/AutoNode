import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/pages/post.dart';

@NowaGenerated({'auto-width': 393.0, 'auto-height': 808.0})
class MainNavWithPost extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MainNavWithPost({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;

  final void Function(int) onTap;

  @override
  State<MainNavWithPost> createState() {
    return _MainNavWithPostState();
  }
}

@NowaGenerated()
class _MainNavWithPostState extends State<MainNavWithPost> {
  void _onNavItemTapped(BuildContext context, int index) {
    if (index == widget.currentIndex) {
      return;
    }
    widget.onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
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
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Positioned(
              bottom: 20.0,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Post()),
                  );
                },
                child: Container(
                  width: 64.0,
                  height: 64.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colorScheme.primary, colorScheme.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.4),
                        blurRadius: 16.0,
                        offset: const Offset(0.0, 4.0),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.add,
                    color: colorScheme.onPrimary,
                    size: 32.0,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 738.0,
              left: 0.0,
              width: 393.0,
              height: 70.0,
              child: Container(
                height: 70.0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      context: context,
                      icon: Icons.home_outlined,
                      selectedIcon: Icons.home,
                      label: 'Home',
                      index: 0,
                    ),
                    _buildNavItem(
                      context: context,
                      icon: Icons.people_outline,
                      selectedIcon: Icons.people,
                      label: 'Experts',
                      index: 1,
                    ),
                    const SizedBox(width: 60.0),
                    _buildNavItem(
                      context: context,
                      icon: Icons.work_outline,
                      selectedIcon: Icons.work,
                      label: 'Jobs',
                      index: 2,
                    ),
                    _buildNavItem(
                      context: context,
                      icon: Icons.chat_bubble_outline,
                      selectedIcon: Icons.chat_bubble,
                      label: 'Chats',
                      index: 3,
                    ),
                  ],
                ),
              ),
            ),
          ],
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
    return GestureDetector(
      onTap: () => _onNavItemTapped(context, index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
              size: 26.0,
            ),
            const SizedBox(height: 4.0),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
