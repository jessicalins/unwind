import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';
import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/tag_chip.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';
import '../home/parked_dialog.dart';

/// "Was hat dir heute gutgetan?" – pick tags, then save.
class JournalReflectionScreen extends ConsumerStatefulWidget {
  const JournalReflectionScreen({super.key});

  @override
  ConsumerState<JournalReflectionScreen> createState() =>
      _JournalReflectionScreenState();
}

class _JournalReflectionScreenState
    extends ConsumerState<JournalReflectionScreen> {
  final _selected = Set.of(MockData.preselectedReflection);

  void _toggle(String tag) => setState(() {
        if (!_selected.remove(tag)) _selected.add(tag);
      });

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      crossAxisAlignment: CrossAxisAlignment.center,
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 14),
        Image.asset(UnwindImages.bikeGirl, width: 430, height: 382),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            'Abgesehen davon, deine Gedanken loszuwerden\n'
            '- was hat dir heute gutgetan?',
            style: UnwindText.bodyM.copyWith(fontSize: 15.5),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 26),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tag in MockData.reflectionOptions)
                TagChip(
                  label: tag,
                  minWidth: 71,
                  horizontalPadding: 12,
                  selected: _selected.contains(tag),
                  onTap: () => _toggle(tag),
                ),
            ],
          ),
        ),
        const SizedBox(height: 58),
        PillButton(
          label: 'Speichern und beenden',
          onPressed: () {
            final added = ref
                .read(parkedItemsProvider.notifier)
                .addFromText(ref.read(journalDraftProvider));
            ref.read(journalDraftProvider.notifier).state = '';
            ref.read(showParkedSummaryProvider.notifier).state = added;
            context.go(Routes.home);
          },
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
