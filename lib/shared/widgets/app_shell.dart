import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../theme/tokens.dart';
import '../assets.dart';

/// Scaffold with the Figma bottom navigation ("Menu List"): Home / Du /
/// Einstellungen, 115 px high on the sage surface, with a 56 × 2 indicator
/// line above the active item.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _items = [
    (icon: UnwindIcons.home, label: 'Home', iconWidth: 74.0),
    (icon: UnwindIcons.user, label: 'Du', iconWidth: 24.0),
    (icon: UnwindIcons.settings, label: 'Einstellungen', iconWidth: 26.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: Container(
        color: UnwindColors.surfaceSage,
        height: UnwindSpacing.navBarHeight,
        child: Row(
          children: [
            const SizedBox(width: 12),
            for (var i = 0; i < _items.length; i++)
              Expanded(
                child: _NavItem(
                  icon: _items[i].icon,
                  iconWidth: _items[i].iconWidth,
                  label: _items[i].label,
                  active: shell.currentIndex == i,
                  onTap: () => shell.goBranch(i, initialLocation: true),
                ),
              ),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.iconWidth,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String icon;
  final double iconWidth;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? UnwindColors.textPrimary : UnwindColors.textTertiary;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            const SizedBox(height: 11),
            Container(
              width: 56,
              height: 2,
              color: active ? UnwindColors.textPrimary : Colors.transparent,
            ),
            const SizedBox(height: 21),
            SvgPicture.asset(
              icon,
              height: 24,
              width: iconWidth,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(height: 6),
            Text(label, style: UnwindText.navLabel.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
