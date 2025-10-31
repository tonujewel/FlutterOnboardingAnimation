import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/color_manager.dart';

class OnboardingPageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Widget? child;
  final double angle;

  const OnboardingPageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.child,
    required this.angle,
  });

  Color _getPageIndicatorColor(int pageIndex) =>
      pageIndex <= currentPage ? ColorManager.primaryColor : ColorManager.primaryColor.withAlpha((0.25 * 255).round());

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _FullCirclePageIndicatorPainter(
        totalPages: totalPages,
        currentPage: currentPage,
        angle: angle,
        getColor: _getPageIndicatorColor,
      ),
      child: child,
    );
  }
}

class _FullCirclePageIndicatorPainter extends CustomPainter {
  final int totalPages;
  final int currentPage;
  final double angle;
  final Color Function(int index) getColor;

  _FullCirclePageIndicatorPainter({
    required this.totalPages,
    required this.currentPage,
    required this.angle,
    required this.getColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (totalPages == 0) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: (size.shortestSide + 12.0) / 2,
    );

    final double sweepPerPage = (2 * pi) / totalPages;

    for (int i = 0; i < totalPages; i++) {
      paint.color = getColor(i);

      final startAngle = (angle + (i * sweepPerPage)) % (2 * pi);

      canvas.drawArc(rect, startAngle, sweepPerPage - 0.30, false, paint);
    }
  }

  @override
  bool shouldRepaint(_FullCirclePageIndicatorPainter oldDelegate) {
    return currentPage != oldDelegate.currentPage || angle != oldDelegate.angle || totalPages != oldDelegate.totalPages;
  }
}
