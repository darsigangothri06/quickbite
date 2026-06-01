import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/theme/app_colors.dart';

/// Stylized fake map preview with ambient motion dots.
class DeliveryMapPlaceholder extends StatefulWidget {
  const DeliveryMapPlaceholder({super.key});

  @override
  State<DeliveryMapPlaceholder> createState() => _DeliveryMapPlaceholderState();
}

class _DeliveryMapPlaceholderState extends State<DeliveryMapPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF1A237E),
                      const Color(0xFF283593),
                      AppColors.surfaceVariantDark,
                    ]
                  : [
                      const Color(0xFFE3F2FD),
                      const Color(0xFFBBDEFB),
                      const Color(0xFFFFF8E1),
                    ],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _DotFieldPainter(animation: _controller),
                ),
              ),
              Icon(
                Icons.delivery_dining_rounded,
                size: 56.sp,
                color:
                    isDark ? Colors.white70 : Colors.indigo.withValues(alpha: 0.75),
              ),
              Positioned(
                bottom: 12.h,
                left: 0,
                right: 0,
                child: Text(
                  'Live map preview',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: isDark
                            ? Colors.white70
                            : AppColors.onSurfaceLight.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DotFieldPainter extends CustomPainter {
  _DotFieldPainter({required this.animation}) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final paint = Paint()..style = PaintingStyle.fill;

    const rows = 4;
    const cols = 6;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final dx = (c + 0.5) / cols * size.width;
        final dy = (r + 0.5) / rows * size.height;
        final phase = (r + c) * 0.18;
        final wave = (math.sin(2 * math.pi * (t + phase)) + 1) / 2;
        final radius = 2.0 + wave * 3.0;
        paint.color = Colors.white.withValues(alpha: 0.15 + wave * 0.35);
        canvas.drawCircle(Offset(dx, dy), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotFieldPainter oldDelegate) => true;
}
