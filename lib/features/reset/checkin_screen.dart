import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Kurz einchecken." – stress & energy sliders (0–10). Paid only.
class CheckinScreen extends StatefulWidget {
  const CheckinScreen({super.key});

  @override
  State<CheckinScreen> createState() => _CheckinScreenState();
}

class _CheckinScreenState extends State<CheckinScreen> {
  double _stress = 8.5; // initial thumb positions as drawn in Figma
  double _energy = 7;

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      children: [
        const SizedBox(height: 24),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text('Kurz einchecken.', style: UnwindText.displayLg),
        ),
        const SizedBox(height: 16),
        Text('Damit wir es gut für dich\nabstimmen können.',
            style: UnwindText.bodyS),
        const SizedBox(height: 60),
        _Question(
          label: 'Wie gestresst fühlst du dich gerade?',
          value: _stress,
          onChanged: (v) => setState(() => _stress = v),
        ),
        const SizedBox(height: 50),
        _Question(
          label: 'Wie viel körperliche Energie hast du gerade?',
          value: _energy,
          onChanged: (v) => setState(() => _energy = v),
        ),
        const SizedBox(height: 100),
        Center(
          child: Text(
            'Es gibt keine richtigen oder falschen Antworten.',
            style: UnwindText.caption,
          ),
        ),
        const SizedBox(height: 44),
        Center(
          child: PillButton(
            label: 'Weiter',
            onPressed: () => context.push(Routes.resetVorschlag),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _Question extends StatelessWidget {
  const _Question(
      {required this.label, required this.value, required this.onChanged});

  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final small = UnwindText.caption.copyWith(fontSize: 12);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: UnwindText.bodyS.copyWith(fontSize: 13)),
        const SizedBox(height: 18),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            // Flush with the screen padding like in Figma.
            padding: EdgeInsets.zero,
          ),
          child: Slider(value: value, min: 0, max: 10, onChanged: onChanged),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text('0', style: small), Text('10', style: small)],
        ),
      ],
    );
  }
}
