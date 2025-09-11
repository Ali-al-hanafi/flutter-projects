import 'package:flutter/material.dart';

class TweenAnim extends StatefulWidget {
  const TweenAnim({
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  final Duration duration;

  @override
  State<TweenAnim> createState() => _TweenAnimState();
}

class _TweenAnimState extends State<TweenAnim> {
  double end = 6.0;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: end),
      duration: widget.duration,
      onEnd: () {
        setState(() {
          end = end == 6.0 ? 0.0 : 6.0;
        });
      },
      builder: (context, value, child) {
        return Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black87,
                blurRadius: value,
                spreadRadius: value / 2,
                offset: Offset(value, value),
              ),
            ],
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                "https://images.unsplash.com/photo-1627467658687-4accff8724a5?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0",
              ),
            ),
          ),
        );
      },
    );
  }
}
