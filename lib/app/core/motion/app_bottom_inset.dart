import 'package:flutter/widgets.dart';

/// Space that floating chrome (the dashboard's tab bar) takes at the bottom
/// of the screen. Floating buttons inside the dashboard read it to rise
/// above the bar; elsewhere it is zero.
class AppBottomInset extends InheritedWidget {
  final double value;

  const AppBottomInset({
    super.key,
    required this.value,
    required super.child,
  });

  static double of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AppBottomInset>()?.value ?? 0;

  @override
  bool updateShouldNotify(covariant AppBottomInset oldWidget) => oldWidget.value != value;
}
