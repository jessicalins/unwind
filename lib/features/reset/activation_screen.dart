import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Sanfte Aktivierung" – 3-minute guided movement with progress + pause.
/// Paid only. Audio is not part of the prototype.
class ActivationScreen extends StatefulWidget {
  const ActivationScreen({super.key});

  static const duration = Duration(minutes: 3);

  @override
  State<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends State<ActivationScreen>
    with SingleTickerProviderStateMixin {
  late final _progress =
      AnimationController(vsync: this, duration: ActivationScreen.duration)
        ..addStatusListener((s) {
          if (s == AnimationStatus.completed) _finish();
        })
        ..forward();

  bool _finished = false;

  void _finish() {
    if (!mounted || _finished) return;
    _finished = true;
    _progress.stop();
    context.pushReplacement(Routes.resetFertig);
  }

  void _togglePause() => setState(() {
        _progress.isAnimating ? _progress.stop() : _progress.forward();
      });

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      crossAxisAlignment: CrossAxisAlignment.center,
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 18),
        Text(
          'Sanfte\nAktivierung',
          style: UnwindText.displayXL,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 39),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: AnimatedBuilder(
            animation: _progress,
            builder: (_, __) => ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                // Figma shows the bar ~45 % filled as a snapshot mid-exercise.
                value: _progress.value,
                minHeight: 5,
                color: UnwindColors.accentSage,
                backgroundColor: UnwindColors.surfaceSage,
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        Container(
          width: double.infinity,
          height: 315,
          color: UnwindColors.accentLavender,
          alignment: Alignment.bottomCenter,
          child: Image.asset(UnwindImages.stretching, width: 400, height: 308),
        ),
        const SizedBox(height: 40),
        _PauseButton(paused: !_progress.isAnimating, onTap: _togglePause),
        const SizedBox(height: 30),
        PillButton(label: 'Übung beenden', onPressed: _finish),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _PauseButton extends StatelessWidget {
  const _PauseButton({required this.paused, required this.onTap});

  final bool paused;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: paused ? 'Fortsetzen' : 'Pause',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 45,
          height: 45,
          decoration: const BoxDecoration(
            color: UnwindColors.accentBlue,
            shape: BoxShape.circle,
            boxShadow: UnwindShadows.light,
          ),
          child: Center(
            child: paused
                ? const Icon(Icons.play_arrow_rounded,
                    color: UnwindColors.textPrimary, size: 22)
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < 2; i++)
                        Container(
                          width: 1.5,
                          height: 16,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          color: UnwindColors.textPrimary,
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
