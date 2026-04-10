import 'dart:math';
import 'package:flutter/material.dart';

class CircularSlider extends StatefulWidget {
  final double value;
  final double max;
  final double size;
  final double strokeWidth;
  final Color color;
  final int? divisions;
  final Widget? centerWidget;
  final Function(double) onChanged;

  const CircularSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.max = 100,
    this.size = 150,
    this.strokeWidth = 10,
    this.color = Colors.blue,
    this.divisions,
    this.centerWidget,
  });

  @override
  State<CircularSlider> createState() => CircularSliderState();
}

class CircularSliderState extends State<CircularSlider> {
  late double currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.value;
  }

  void _updateValue(Offset position) {
    final center = Offset(widget.size / 2, widget.size / 2);

    final angle = atan2(
      position.dy - center.dy,
      position.dx - center.dx,
    );

    double progress = (angle + pi / 2) / (2 * pi);

    if (progress < 0) progress += 1;

    double value = progress * widget.max;

    /// divisions
    if (widget.divisions != null && widget.divisions! > 0) {
      double step = widget.max / widget.divisions!;
      value = (value / step).round() * step;
    }

    setState(() {
      currentValue = value.clamp(0, widget.max);
    });

    widget.onChanged(currentValue);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        RenderBox box = context.findRenderObject() as RenderBox;
        Offset local = box.globalToLocal(details.globalPosition);
        _updateValue(local);
      },
      child: SizedBox(
        height: widget.size,
        width: widget.size,
        child: CustomPaint(
          painter: _CirclePainter(
            value: currentValue,
            max: widget.max,
            color: widget.color,
            strokeWidth: widget.strokeWidth,
          ),
          child: Center(
            child: widget.centerWidget ??
                Text(
                  currentValue.toInt().toString(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double value;
  final double max;
  final Color color;
  final double strokeWidth;

  _CirclePainter({
    required this.value,
    required this.max,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final track = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawArc(rect, -pi / 2, 2 * pi, false, track);

    final progress = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    double sweep = (value / max) * 2 * pi;

    canvas.drawArc(rect, -pi / 2, sweep, false, progress);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}