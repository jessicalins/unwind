import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';
import '../../routing/routes.dart';
import '../../shared/widgets/buttons.dart';
import '../../theme/tokens.dart';

/// Number of items just parked; > 0 makes Home show the summary modal
/// (after journaling). Reset to 0 once shown.
final showParkedSummaryProvider = StateProvider<int>((ref) => 0);

/// "Für morgen geparkt" modal over a faded Home screen.
/// [startWithList] false → "[added] Dinge sicher für morgen geparkt." first.
Future<void> showParkedDialog(BuildContext context,
    {required bool startWithList, int added = 0}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Schließen',
    barrierColor: UnwindColors.scrim,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, _, __) =>
        _ParkedDialog(startWithList: startWithList, added: added),
    transitionBuilder: (context, anim, _, child) =>
        FadeTransition(opacity: anim, child: child),
  );
}

class _ParkedDialog extends ConsumerStatefulWidget {
  const _ParkedDialog({required this.startWithList, required this.added});

  final bool startWithList;
  final int added;

  @override
  ConsumerState<_ParkedDialog> createState() => _ParkedDialogState();
}

class _ParkedDialogState extends ConsumerState<_ParkedDialog> {
  late bool _showList = widget.startWithList;

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(parkedItemsProvider);
    final close = Navigator.of(context).pop;
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: (MediaQuery.sizeOf(context).width - 32).clamp(0.0, 355.0),
          constraints: const BoxConstraints(minHeight: 268),
          padding: const EdgeInsets.fromLTRB(25, 23, 25, 34),
          decoration: BoxDecoration(
            color: UnwindColors.surfaceLavender,
            borderRadius: BorderRadius.circular(UnwindRadii.modal),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CloseCircleButton(onPressed: close, size: 24),
              const SizedBox(height: 25),
              if (!_showList) ...[
                Text(
                  widget.added == 1
                      ? '1 Ding sicher für morgen geparkt.'
                      : '${widget.added} Dinge sicher für morgen geparkt.',
                  style: UnwindText.headingS,
                ),
                const SizedBox(height: 24),
                Text('Du musst jetzt nichts tun.', style: UnwindText.bodyM),
                const SizedBox(height: 50),
                _Buttons(
                  secondary: 'Jetzt ansehen',
                  onSecondary: () => setState(() => _showList = true),
                  onPrimary: close,
                ),
              ] else ...[
                Text('Für morgen geparkt:', style: UnwindText.headingS),
                const SizedBox(height: 14),
                for (final item in items)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text('•  $item',
                        style: UnwindText.bodyS.copyWith(height: 20 / 14)),
                  ),
                const SizedBox(height: 30),
                _Buttons(
                  secondary: 'Bearbeiten',
                  onSecondary: () {
                    close();
                    context.go(Routes.morgenBearbeiten);
                  },
                  onPrimary: close,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Buttons extends StatelessWidget {
  const _Buttons({
    required this.secondary,
    required this.onSecondary,
    required this.onPrimary,
  });

  final String secondary;
  final VoidCallback onSecondary;
  final VoidCallback onPrimary;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 12,
        children: [
          PillButton(
            label: secondary,
            variant: PillButtonVariant.secondary,
            onPressed: onSecondary,
          ),
          PillButton(label: 'Alles gut', onPressed: onPrimary),
        ],
      ),
    );
  }
}
