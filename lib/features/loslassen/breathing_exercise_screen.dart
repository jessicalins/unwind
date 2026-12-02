import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/step_dots.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Loslassen-Übung": intro ("Lass uns langsamer werden.") followed by four
/// breathing steps (ein / aus / ein / aus). Advances on its own; tapping
/// anywhere skips to the next step.
class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});

  static const introDuration = Duration(seconds: 3);
  static const breathDuration = Duration(seconds: 4);

  @override
  State<BreathingExerciseScreen> createState() =>
      _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen> {
  static const _breaths = [true, false, true, false]; // true = Atme ein
  static const _totalDots = 6; // as drawn in Figma

  int _step = 0; // 0 = intro, 1…4 = breaths
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(
      _step == 0
          ? BreathingExerciseScreen.introDuration
          : BreathingExerciseScreen.breathDuration,
      _next,
    );
  }

  void _next() {
    if (!mounted) return;
    if (_step >= _breaths.length) {
      _timer?.cancel();
      context.pushReplacement(Routes.uebungFertig);
      return;
    }
    setState(() => _step++);
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _next,
      child: UnwindPage(
        crossAxisAlignment: CrossAxisAlignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _step == 0
                ? const _Intro()
                : _Breath(inhale: _breaths[_step - 1]),
          ),
          const SizedBox(height: 25),
          _step == 0
              ? const StepDots(count: 1, filled: 0)
              : StepDots(count: _totalDots, filled: _step),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('intro'),
      children: [
        const SizedBox(height: 64),
        Text(
          'Lass uns langsamer\nwerden.',
          style: UnwindText.displayL,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 50),
        Image.asset(UnwindImages.meditating, width: 400, height: 320),
        const SizedBox(height: 42),
        Text('Folge einfach mit.', style: UnwindText.bodyL),
      ],
    );
  }
}

class _Breath extends StatefulWidget {
  const _Breath({required this.inhale});

  final bool inhale;

  @override
  State<_Breath> createState() => _BreathState();
}

class _BreathState extends State<_Breath> {
  static const _big = 310.0;
  static const _small = 170.0;

  // Start from the opposite size so the circle visibly grows or shrinks.
  late double _size = widget.inhale ? _small : _big;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _size = widget.inhale ? _big : _small);
    });
  }

  @override
  void didUpdateWidget(covariant _Breath old) {
    super.didUpdateWidget(old);
    if (old.inhale != widget.inhale) _size = widget.inhale ? _big : _small;
  }

  @override
  Widget build(BuildContext context) {
    // 310 px at the Figma width (430); smaller on narrower screens.
    final scale =
        ((MediaQuery.sizeOf(context).width - 30) / _big).clamp(0.0, 1.0);
    return Column(
      children: [
        const SizedBox(height: 107),
        SizedBox.square(
          dimension: _big * scale,
          child: Center(
            child: AnimatedContainer(
              duration: BreathingExerciseScreen.breathDuration,
              curve: Curves.easeInOut,
              width: _size * scale,
              height: _size * scale,
              decoration: const BoxDecoration(
                color: UnwindColors.accentSage,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(height: 55),
        Text(widget.inhale ? 'Atme ein.' : 'Atme aus.',
            style: UnwindText.displayS),
        const SizedBox(height: 30),
        Text('Mehr musst du gerade nicht tun.', style: UnwindText.bodyS),
      ],
    );
  }
}
