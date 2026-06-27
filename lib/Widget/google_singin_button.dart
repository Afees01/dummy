import 'package:flutter/material.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 54,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.white),
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    color: Colors.blue, strokeWidth: 2.5),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Google "G" logo built with pure Flutter
                  _GoogleLogo(size: 22),
                  const SizedBox(width: 12),
                  const Text(
                    'Sign in with Google',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

// ── Minimal Google "G" logo painted with Canvas ────────────────

class _GoogleLogo extends StatelessWidget {
  const _GoogleLogo({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _GoogleLogoPainter(),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final cx = r;
    final cy = r;

    // Background circle
    canvas.drawCircle(
      Offset(cx, cy),
      r,
      Paint()..color = Colors.white,
    );

    // Segment colors
    const blue = Color(0xFF4285F4);
    const red = Color(0xFFEA4335);
    const yellow = Color(0xFFFBBC05);
    const green = Color(0xFF34A853);

    final segPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.2
      ..strokeCap = StrokeCap.butt;

    // Blue  (right arc ~ 120°)
    segPaint.color = blue;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.65),
        -0.3, 2.1, false, segPaint);

    // Red   (top-left arc ~ 120°)
    segPaint.color = red;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.65),
        -0.3 + 2.1, 2.1, false, segPaint);

    // Yellow / Green (bottom arc ~ 120°)
    segPaint.color = yellow;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.65),
        -0.3 + 4.2, 1.05, false, segPaint);

    segPaint.color = green;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.65),
        -0.3 + 4.2 + 1.05, 1.05, false, segPaint);

    // Horizontal bar of the "G"
    final barPaint = Paint()
      ..color = blue
      ..strokeWidth = size.width * 0.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx, cy),
      Offset(cx + r * 0.65, cy),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
