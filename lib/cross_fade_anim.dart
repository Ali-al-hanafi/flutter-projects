import 'package:flutter/material.dart';

class CrossFadeAnim extends StatefulWidget {
  const CrossFadeAnim({
    super.key,
    required this.widget1,
    required this.widget2,
    this.radius = 30,
    this.duration = const Duration(milliseconds: 500),
  });

  final Widget widget1;
  final Widget widget2;
  final Duration duration;
  final double radius;

  @override
  State<CrossFadeAnim> createState() => _CrossFadeAnimState();
}

class _CrossFadeAnimState extends State<CrossFadeAnim> {
  bool crossFadeState = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(widget.radius),

      child: InkWell(
        borderRadius: BorderRadius.circular(widget.radius),
        onTap: () => setState(() {
          crossFadeState = !crossFadeState;
        }),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius),
          child: AnimatedCrossFade(
            firstChild: widget.widget1,
            secondChild: widget.widget2,
            crossFadeState: crossFadeState
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            duration: widget.duration,
          ),
        ),
      ),
    );
  }
}
