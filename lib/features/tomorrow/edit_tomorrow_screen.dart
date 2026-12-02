import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/mock_data.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/note_field.dart';
import '../../shared/widgets/title_with_image.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Für morgen bearbeiten." – edit the parked list (one item per line).
/// No back button in the Figma design; "Abbrechen" closes the screen.
class EditTomorrowScreen extends ConsumerStatefulWidget {
  const EditTomorrowScreen({super.key});

  @override
  ConsumerState<EditTomorrowScreen> createState() => _EditTomorrowScreenState();
}

class _EditTomorrowScreenState extends ConsumerState<EditTomorrowScreen> {
  static const _bullet = '•  ';
  late final _controller = TextEditingController(
    text: ref.read(parkedItemsProvider).map((e) => '$_bullet$e').join('\n'),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final items = _controller.text
        .split('\n')
        .map((l) => l.replaceFirst(RegExp(r'^\s*[•\-\*]\s*'), '').trim())
        .where((l) => l.isNotEmpty)
        .toList();
    ref.read(parkedItemsProvider.notifier).replaceAll(items);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      showBack: false,
      children: [
        Transform.translate(
          offset: const Offset(0, -24),
          child: const TitleWithImage(
            title: 'Für morgen\nbearbeiten.',
            image: UnwindImages.notepadPencil,
            imageSize: Size(113, 104),
            imageOffset: Offset(8, 0),
            titleTopPadding: 16,
          ),
        ),
        const SizedBox(height: 26),
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Text(
            'Du kannst hier alles anpassen - oder es einfach lassen.',
            style: UnwindText.bodyM,
          ),
        ),
        const SizedBox(height: 36),
        NoteField(controller: _controller, height: 355),
        const SizedBox(height: 49),
        // Side by side as in Figma; stacks on screens too narrow for both.
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              PillButton(
                label: 'Abbrechen',
                variant: PillButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
              PillButton(label: 'Speichern für morgen', onPressed: _save),
            ],
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
