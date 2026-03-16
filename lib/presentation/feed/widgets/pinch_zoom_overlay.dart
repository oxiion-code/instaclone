
// ── Full-screen pinch-zoom overlay ──────────────────────────────
import 'package:flutter/material.dart';

class PinchZoomOverlay extends StatefulWidget {
  final String imageUrl;
  const PinchZoomOverlay({super.key, required this.imageUrl});

  @override
  State<PinchZoomOverlay> createState() => _PinchZoomOverlayState();
}

class _PinchZoomOverlayState extends State<PinchZoomOverlay>
    with SingleTickerProviderStateMixin {
  late final TransformationController _ctrl;
  late final AnimationController _animCtrl;
  Animation<Matrix4>? _resetAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = TransformationController();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    )..addListener(() {
      if (_resetAnim != null) _ctrl.value = _resetAnim!.value;
    });
    _animCtrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  void _onInteractionEnd(ScaleEndDetails _) {
    _resetAnim = Matrix4Tween(
      begin: _ctrl.value,
      end: Matrix4.identity(),
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutBack));
    _animCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: InteractiveViewer(
            transformationController: _ctrl,
            minScale: 1,
            maxScale: 6,
            onInteractionEnd: _onInteractionEnd,
            child: Image.network(widget.imageUrl),
          ),
        ),
      ),
    );
  }
}
