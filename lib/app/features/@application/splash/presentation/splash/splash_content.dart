import 'package:flutter/material.dart';

import 'widgets/splash_murmuration_widget.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Stack(
      children: [
        // Opening scene
        const Positioned.fill(
          child: SplashMurmurationWidget(),
        ),

      ],
    );
  }
}
