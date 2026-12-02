import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/success_check.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Gut gemacht." – end of the Loslassen-Übung.
class ExerciseDoneScreen extends StatelessWidget {
  const ExerciseDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 62),
        Text('Gut gemacht.', style: UnwindText.displayL),
        const SizedBox(height: 92),
        const SuccessCheck(size: 198),
        const SizedBox(height: 118),
        Text('Der Rest kann warten.', style: UnwindText.bodyL),
        const SizedBox(height: 59),
        PillButton(label: 'Beenden', onPressed: () => context.go(Routes.home)),
        const SizedBox(height: 40),
      ],
    );
  }
}
