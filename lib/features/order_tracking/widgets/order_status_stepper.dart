import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/extensions/date_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/data/models/order_status.dart';

class OrderStatusStepper extends StatefulWidget {
  const OrderStatusStepper({
    super.key,
    required this.currentStatus,
    required this.placedAt,
    this.stepTimestamps = const {},
  });

  final OrderStatus currentStatus;
  final DateTime placedAt;
  final Map<OrderStatus, DateTime> stepTimestamps;

  @override
  State<OrderStatusStepper> createState() => _OrderStatusStepperState();
}

class _OrderStatusStepperState extends State<OrderStatusStepper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  static const _sequence = <OrderStatus>[
    OrderStatus.placed,
    OrderStatus.confirmed,
    OrderStatus.preparing,
    OrderStatus.pickedUp,
    OrderStatus.onTheWay,
    OrderStatus.delivered,
  ];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.currentStatus == OrderStatus.cancelled) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Icon(Icons.cancel_outlined, color: Colors.red, size: 28.sp),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    'This order was cancelled.',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.red.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final activeIdx = _indexFor(widget.currentStatus);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _sequence.length; i++) ...[
          _StepRow(
            title: _label(_sequence[i]),
            isPast: i < activeIdx,
            isCurrent: i == activeIdx,
            pulse: _pulse,
            subtitle: _subtitleForStep(_sequence[i]),
          ),
          if (i < _sequence.length - 1)
            _TimelineConnector(done: i < activeIdx),
        ],
      ],
    );
  }

  int _indexFor(OrderStatus status) {
    final idx = _sequence.indexOf(status);
    return idx < 0 ? 0 : idx;
  }

  String _label(OrderStatus s) => switch (s) {
        OrderStatus.placed => 'Placed',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.preparing => 'Preparing',
        OrderStatus.pickedUp => 'Picked up',
        OrderStatus.onTheWay => 'On the way',
        OrderStatus.delivered => 'Delivered',
        OrderStatus.cancelled => 'Cancelled',
      };

  String? _subtitleForStep(OrderStatus s) {
    if (s == OrderStatus.placed) {
      return widget.placedAt.formatDateTime;
    }
    final ts = widget.stepTimestamps[s];
    return ts?.formatDateTime;
  }
}

class _TimelineConnector extends StatelessWidget {
  const _TimelineConnector({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 21.w),
      child: SizedBox(
        height: 18.h,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: 3.w,
            height: double.infinity,
            decoration: BoxDecoration(
              color: done ? AppColors.success : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.title,
    required this.isPast,
    required this.isCurrent,
    required this.pulse,
    required this.subtitle,
  });

  final String title;
  final bool isPast;
  final bool isCurrent;
  final Animation<double> pulse;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final indicator = AnimatedBuilder(
      animation: pulse,
      builder: (context, child) {
        final scale =
            isCurrent ? 1.0 + 0.12 * pulse.value : 1.0;
        return Transform.scale(scale: scale, child: child);
      },
      child: _Dot(
        variant: isPast
            ? _DotVariant.complete
            : isCurrent
                ? _DotVariant.current
                : _DotVariant.future,
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 44.w, child: Center(child: indicator)),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 2.h),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

enum _DotVariant { complete, current, future }

class _Dot extends StatelessWidget {
  const _Dot({required this.variant});

  final _DotVariant variant;

  @override
  Widget build(BuildContext context) {
    final size = 22.w;
    switch (variant) {
      case _DotVariant.complete:
        return Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success,
          ),
          child: Icon(Icons.check, size: 14.sp, color: Colors.white),
        );
      case _DotVariant.current:
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.45),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
        );
      case _DotVariant.future:
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey.shade300,
            border: Border.all(color: Colors.grey.shade400, width: 1),
          ),
        );
    }
  }
}
