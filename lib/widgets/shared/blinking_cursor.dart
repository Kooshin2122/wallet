import 'package:flutter/material.dart';

/// A reusable blinking cursor widget that fades in and out
class BlinkingCursor extends StatefulWidget {
  /// The color of the cursor
  final Color color;

  /// The width of the cursor
  final double width;

  /// The height of the cursor
  final double height;

  /// The margin to apply around the cursor
  final EdgeInsets margin;

  /// The duration of the blinking animation
  final Duration duration;

  const BlinkingCursor({
    super.key,
    this.color = const Color(0xFF4CAF50),
    this.width = 2,
    this.height = 24,
    this.margin = const EdgeInsets.only(left: 4),
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  State<BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: widget.width,
        height: widget.height,
        color: widget.color,
        margin: widget.margin,
      ),
    );
  }
}
