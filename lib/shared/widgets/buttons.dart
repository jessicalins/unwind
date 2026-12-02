import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/tokens.dart';
import '../assets.dart';

enum PillButtonVariant { primary, secondary }

/// Figma "btn-sm-10": 40 px pill, sage (primary) or blue (secondary).
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = PillButtonVariant.primary,
    this.width,
  });

  final String label;
  final VoidCallback? onPressed;
  final PillButtonVariant variant;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final bg = variant == PillButtonVariant.primary
        ? UnwindColors.accentSage
        : UnwindColors.accentBlue;
    return SizedBox(
      height: UnwindSpacing.buttonHeight,
      width: width,
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              widthFactor: 1,
              child: Text(label, style: UnwindText.button, maxLines: 1),
            ),
          ),
        ),
      ),
    );
  }
}

/// 40 px sage circle with the back arrow from Figma ("Group 35").
class BackCircleButton extends StatelessWidget {
  const BackCircleButton({super.key, this.onPressed, this.pointRight = false});

  final VoidCallback? onPressed;
  final bool pointRight;

  @override
  Widget build(BuildContext context) {
    return _CircleButton(
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      semanticLabel: pointRight ? 'Weiter' : 'Zurück',
      child: Transform.rotate(
        angle: pointRight ? math.pi : 0,
        child: SvgPicture.asset(UnwindIcons.arrowBack, width: 18, height: 14),
      ),
    );
  }
}

/// Sage circle with an "X" (paywall close, modal close).
class CloseCircleButton extends StatelessWidget {
  const CloseCircleButton({super.key, required this.onPressed, this.size = 40});

  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return _CircleButton(
      size: size,
      onPressed: onPressed,
      semanticLabel: 'Schließen',
      child: CustomPaint(
        size: Size.square(size * 0.35),
        painter: _CrossPainter(),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.onPressed,
    required this.child,
    required this.semanticLabel,
    this.size = 40,
  });

  final VoidCallback onPressed;
  final Widget child;
  final String semanticLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onPressed,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: UnwindColors.accentSage,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

class _CrossPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = UnwindColors.textPrimary
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), p);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Outlined circle with a right chevron (card affordance in Figma).
class ChevronCircle extends StatelessWidget {
  const ChevronCircle({super.key, this.size = 32, this.strokeWidth = 1.5});

  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) => CustomPaint(
      size: Size.square(size), painter: _ChevronCirclePainter(strokeWidth));
}

class _ChevronCirclePainter extends CustomPainter {
  _ChevronCirclePainter(this.strokeWidth);
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = UnwindColors.textPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final r = size.width / 2;
    canvas.drawCircle(Offset(r, r), r - strokeWidth / 2, p);
    final s = size.width;
    final path = Path()
      ..moveTo(s * 0.44, s * 0.30)
      ..lineTo(s * 0.62, s * 0.50)
      ..lineTo(s * 0.44, s * 0.70);
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _ChevronCirclePainter old) =>
      old.strokeWidth != strokeWidth;
}
