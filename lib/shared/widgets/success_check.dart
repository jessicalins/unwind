import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';

/// Teal circle with a white check ("Allura - Check Icon" in Figma).
/// Drawn in code because the source image was not exported.
class SuccessCheck extends StatelessWidget {
  const SuccessCheck({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _SuccessCheckPainter());
}

class _SuccessCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    canvas.drawCircle(
      Offset(s / 2, s / 2),
      s / 2,
      Paint()..color = UnwindColors.successTeal,
    );
    final p = Paint()
      ..color = UnwindColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(s * 0.29, s * 0.57)
      ..lineTo(s * 0.43, s * 0.69)
      ..lineTo(s * 0.74, s * 0.30);
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Thin check used inside the completed weekday circle ("curved / check").
class ThinCheck extends StatelessWidget {
  const ThinCheck({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _ThinCheckPainter());
}

class _ThinCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = UnwindColors.textPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(s * 0.2, s * 0.52)
        ..lineTo(s * 0.4, s * 0.72)
        ..lineTo(s * 0.8, s * 0.3),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
