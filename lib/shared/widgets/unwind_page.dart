import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';
import 'buttons.dart';

/// Standard screen body used inside the tab shell: optional back button at the
/// Figma position (12 px below the status bar, 36 px from the left) and
/// scrollable content so small phones don't overflow.
class UnwindPage extends StatelessWidget {
  const UnwindPage({
    super.key,
    required this.children,
    this.showBack = true,
    this.onBack,
    this.leading,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.padding =
        const EdgeInsets.symmetric(horizontal: UnwindSpacing.screenH),
  });

  final List<Widget> children;
  final bool showBack;
  final VoidCallback? onBack;

  /// Replaces the back button (e.g. close button on the paywall).
  final Widget? leading;
  final CrossAxisAlignment crossAxisAlignment;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Padding(
            padding: EdgeInsets.only(top: top + UnwindSpacing.backButtonTop),
            child: Column(
              crossAxisAlignment: crossAxisAlignment,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.only(left: UnwindSpacing.screenH - 1),
                  child: SizedBox(
                    height: 40,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: leading ??
                          (showBack
                              ? BackCircleButton(onPressed: onBack)
                              : null),
                    ),
                  ),
                ),
                Padding(
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: crossAxisAlignment,
                    children: children,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
