import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/note_field.dart';
import '../../shared/widgets/title_with_image.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Gedanken abladen." – free writing.
class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  late final TextEditingController _controller = TextEditingController(
      text: ref.read(journalDraftProvider))
    ..addListener(
        () => ref.read(journalDraftProvider.notifier).state = _controller.text);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      children: [
        const SizedBox(height: 22),
        const TitleWithImage(
          title: 'Gedanken\nabladen.',
          image: UnwindImages.papers,
          imageSize: Size(123, 129),
          imageOffset: Offset(10, -16),
        ),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(
            style: UnwindText.bodyS.copyWith(height: 20 / 14),
            children: [
              TextSpan(
                text: 'Dieser Raum ist nur für dich.\n',
                style: UnwindText.bodyS.copyWith(fontWeight: FontWeight.w700),
              ),
              const TextSpan(
                text:
                    'Schreib deine Gedanken auf, deine To-dos rund um die Arbeit '
                    'und alles, was du vergessen oder loslassen möchtest.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 51),
        NoteField(
          controller: _controller,
          height: 370,
          trailing: BackCircleButton(
            pointRight: true,
            onPressed: () => context.push(Routes.gedankenReflexion),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
