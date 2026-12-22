import 'package:flutter/material.dart';

import '../../../../../core/motion/app_motion.dart';
import '../spotlight_page.dart';

extension SpotlightRouting on BuildContext {
  /// Opens Quick find over the current screen: the screen blurs behind it
  /// and the search field drops in from the top.
  Future<void> showBirdsSpotlight() {
    return Navigator.of(this).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.transparent,
        transitionDuration: AppMotion.page,
        reverseTransitionDuration: AppMotion.medium,
        pageBuilder: (context, animation, secondaryAnimation) => SpotlightPage(
          animation: animation,
        ),
      ),
    );
  }
}
