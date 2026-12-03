import 'package:flutter/material.dart';

import 'theme.dart';

/// The supplied opening asset: 30 frames at 100 ms, so one play-through is 3 s.
const String openingAnimationAsset = 'assets/images/LogoAnimation.webp';
const Duration openingAnimationDuration = Duration(seconds: 3);

/// Plays the brand animation once at launch, then calls [onFinished].
///
/// The WebP loops, so an [AnimationController] — not the codec — ends the
/// opening. A tap skips it, and a missing or undecodable asset also hands off
/// immediately, so the user can never be stranded on a blank opening screen.
class OpeningAnimation extends StatefulWidget {
  const OpeningAnimation({
    super.key,
    this.asset = openingAnimationAsset,
    this.duration = openingAnimationDuration,
    required this.onFinished,
  });

  /// Injected so a test can supply an asset that fails to load.
  final String asset;

  /// Injected so a test can observe the hand-off without a full play-through.
  final Duration duration;

  final VoidCallback onFinished;

  @override
  State<OpeningAnimation> createState() => _OpeningAnimationState();
}

class _OpeningAnimationState extends State<OpeningAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..addStatusListener((status) {
      if (status == AnimationStatus.completed) _finish();
    });

  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    if (_finished || !mounted) return;
    _finished = true;
    _controller.stop();
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Skip opening animation',
      child: GestureDetector(
        onTap: _finish,
        child: Container(
          key: const Key('openingAnimation'),
          color: MoonpetalColors.logoBackdrop,
          alignment: Alignment.center,
          child: Image.asset(
            widget.asset,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) {
              WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
