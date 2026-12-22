import 'dart:math' as math;

import 'package:birds_mobile/app/core/motion/app_iridescence.dart';
import 'package:birds_mobile/app/core/motion/app_motion.dart';
import 'package:birds_mobile/app/core/env/env_ui_configs.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';

/// Opening scene: a murmuration. A flock of small birds sweeps across the
/// sky in loose waves, then gathers into a ring around the centre, where
/// the logo lands with a soft bounce and the flock settles into orbit.
class SplashMurmurationWidget extends StatefulWidget {
  const SplashMurmurationWidget({
    super.key,
  });

  /// How long the opening plays before the app may move on.
  static const duration = Duration(milliseconds: 2300);

  @override
  State<SplashMurmurationWidget> createState() => _SplashMurmurationWidgetState();
}

class _SplashMurmurationWidgetState extends State<SplashMurmurationWidget> with TickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: SplashMurmurationWidget.duration,
  )..forward();

  // Keeps the flock alive (gentle orbit) after the intro.
  late final AnimationController _orbit = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  )..repeat();

  late final List<_Bird> _flock = List.generate(
    72,
    (i) => _Bird.seeded(i),
  );

  @override
  void dispose() {
    _intro.dispose();
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_intro, _orbit]),
      builder: (context, _) {
        final t = _intro.value;
        final logoT = AppMotion.settle.transform(((t - 0.55) / 0.45).clamp(0.0, 1.0));
        final textT = AppMotion.emphasized.transform(((t - 0.72) / 0.28).clamp(0.0, 1.0));

        return Stack(
          fit: StackFit.expand,
          children: [
            // Night-to-dawn sky
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF071F22),
                    Color.lerp(const Color(0xFF0B3B3A), const Color(0xFF2A2250), t)!,
                    Color.lerp(const Color(0xFF14110F), const Color(0xFF5A3A2A), t * 0.8)!,
                  ],
                ),
              ),
            ),

            // Flock
            CustomPaint(
              painter: _MurmurationPainter(
                flock: _flock,
                t: t,
                orbit: _orbit.value,
              ),
            ),

            // Logo lands in the middle of the ring
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 60,
              child: Center(
                child: Opacity(
                  opacity: logoT.clamp(0.0, 1.0),
                  child: Transform.scale(
                    scale: 0.6 + 0.4 * logoT,
                    child: Container(
                      width: 150,
                      height: 150,
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppIridescence.jade.withValues(alpha: 0.35 * logoT.clamp(0.0, 1.0)),
                            blurRadius: 60,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: ShaderMask(
                        shaderCallback: (rect) => LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Color.lerp(const Color(0xFFBFEFE6), const Color(0xFFE7D2FF), _orbit.value)!,
                          ],
                        ).createShader(rect),
                        blendMode: BlendMode.srcATop,
                        child: AppImageWidget(
                          path: AppAssets.slogan,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Name
            Positioned(
              left: 0,
              right: 0,
              bottom: 120,
              child: Opacity(
                opacity: textT,
                child: Transform.translate(
                  offset: Offset(0, 12 * (1 - textT)),
                  child: Text(
                    EnvUiConfigs.appName,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppFonts.family,
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 6 * textT + 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Bird {
  final double phase;
  final double speed;
  final double spread;
  final double size;
  final double ringAngle;
  final double ringRadius;

  const _Bird({
    required this.phase,
    required this.speed,
    required this.spread,
    required this.size,
    required this.ringAngle,
    required this.ringRadius,
  });

  factory _Bird.seeded(int i) {
    final r = math.Random(i * 7919 + 17);
    return _Bird(
      phase: r.nextDouble() * math.pi * 2,
      speed: 0.6 + r.nextDouble() * 0.8,
      spread: 0.4 + r.nextDouble() * 0.9,
      size: 3.2 + r.nextDouble() * 3.4,
      ringAngle: (i / 72) * math.pi * 2 + r.nextDouble() * 0.2,
      ringRadius: 96 + r.nextDouble() * 46,
    );
  }
}

class _MurmurationPainter extends CustomPainter {
  final List<_Bird> flock;
  final double t;
  final double orbit;

  _MurmurationPainter({
    required this.flock,
    required this.t,
    required this.orbit,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 30);
    // Gather from 35% to 80% of the intro.
    final gather = AppMotion.calm.transform(((t - 0.35) / 0.45).clamp(0.0, 1.0));
    final paint = Paint()..style = PaintingStyle.fill;

    for (final bird in flock) {
      // Free flight: the flock centre sweeps in a figure-eight, each bird
      // wobbles around it on its own phase.
      final ft = t * 2.2 * bird.speed + bird.phase;
      final flockCentre = Offset(
        size.width * (0.5 + 0.38 * math.sin(t * 2.4 + 0.6)),
        size.height * (0.42 + 0.18 * math.sin(t * 4.8)),
      );
      final free = flockCentre +
          Offset(
            math.cos(ft * 1.7) * 90 * bird.spread,
            math.sin(ft * 2.3) * 60 * bird.spread,
          );

      // Orbit ring around the logo.
      final a = bird.ringAngle + orbit * math.pi * 2 * (bird.speed > 1 ? 1 : -1) * 0.25;
      final ring = center +
          Offset(
            math.cos(a) * bird.ringRadius,
            math.sin(a) * bird.ringRadius * 0.92,
          );

      final pos = Offset.lerp(free, ring, gather)!;

      // Heading: along the motion, so birds look like they fly.
      final heading = gather < 0.5 ? math.atan2(math.cos(ft * 2.3) * 2.3, -math.sin(ft * 1.7) * 1.7) : a + math.pi / 2;
      final flap = math.sin((t * 18 + orbit * 40) * bird.speed + bird.phase);

      final alpha = (0.35 + 0.55 * (bird.size - 3.2) / 3.4) * (0.6 + 0.4 * (1 - gather * 0.3));
      paint.color = Color.lerp(Colors.white, AppIridescence.jade, gather * 0.4)!.withValues(alpha: alpha.clamp(0.0, 1.0));

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(heading);
      final s = bird.size;
      final wing = s * (0.55 + 0.45 * flap);
      final path = Path()
        ..moveTo(s, 0)
        ..quadraticBezierTo(0, -wing * 0.2, -s, -wing)
        ..quadraticBezierTo(-s * 0.35, 0, -s, wing)
        ..quadraticBezierTo(0, wing * 0.2, s, 0)
        ..close();
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _MurmurationPainter oldDelegate) => true;
}
