import 'package:flutter/material.dart';

class LivePulseBadge extends StatefulWidget {
  final bool isActive;

  const LivePulseBadge({
    super.key,
    required this.isActive,
  });

  @override
  State<LivePulseBadge> createState() => _LivePulseBadgeState();
}

class _LivePulseBadgeState extends State<LivePulseBadge>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _scale;

  @override
  void initState() {
    super.initState();

    if (widget.isActive) {
      _initAnimation();
    }
  }

  void _initAnimation() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);

    _scale = Tween<double>(begin: 0.95, end: 1.08).animate(
      CurvedAnimation(
        parent: _controller!,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void didUpdateWidget(covariant LivePulseBadge oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isActive && _controller == null) {
      _initAnimation();
    } else if (!widget.isActive && _controller != null) {
      _controller!.dispose();
      _controller = null;
      _scale = null;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: widget.isActive
            ? Colors.green
            : Colors.grey.withAlpha(160),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        widget.isActive ? "LIVE" : "OFFLINE",
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.4,
        ),
      ),
    );

    if (!widget.isActive || _scale == null) {
      return badge;
    }

    return ScaleTransition(
      scale: _scale!,
      child: badge,
    );
  }
}
