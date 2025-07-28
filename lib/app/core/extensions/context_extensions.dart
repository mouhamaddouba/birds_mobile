import 'package:bird_matching_app/l10n/localizations/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../global_widgets/app_button_widget.dart';
import '../../global_widgets/app_default_dialog_widget.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(
        this,
      );

  Color get disabledColor => theme.textTheme.bodySmall!.color!;

  double get height => MediaQuery.sizeOf(
        this,
      ).height;

  double get width => MediaQuery.sizeOf(
        this,
      ).width;

  double get paddingTop => MediaQuery.viewInsetsOf(
        this,
      ).top;

  double get paddingBottom => MediaQuery.viewInsetsOf(
        this,
      ).bottom;

  Color get backgroundForSplashAndAuthPages => Theme.of(
        this,
      ).colorScheme.surface;

  Color get textColorForSplashAndAuthPages => Theme.of(
        this,
      ).colorScheme.primary;

  AppLocalizations get localization => AppLocalizations.of(
        this,
      );

  void openDrawer() => Scaffold.of(
        this,
      ).openDrawer();

  Future<T?> showAlertDialog<T>({
    String? title,
    String message = '',
    Widget? icon,
    DialogTypeEnum dialogTypeEnum = DialogTypeEnum.primary,
    String? textOk,
    String? textCancel,
    Widget? content,
    List<AppButtonWidget> actionButtons = const [],
    Function()? onOk,
    Function()? onCancel,
    Function()? onClose,
    bool barrierDismissible = true,
  }) {
    return showDialog(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: (
        BuildContext context,
      ) {
        return AppDefaultDialogWidget(
          title: title,
          message: message,
          icon: icon,
          dialogTypeEnum: dialogTypeEnum,
          textOk: textOk,
          textCancel: textCancel,
          content: content,
          actionButtons: actionButtons,
          onClose: onClose,
          onOk: onOk,
          onCancel: onCancel,
        );
      },
    );
  }
  Future<T?> showAppModalBottomSheet<T>({
    required Widget widget,
    String? barrierLabel,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = true,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useSafeArea = false,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Offset? anchorPoint,
  }) {
    return showModalBottomSheet(
      context: this,
      builder: (BuildContext context) {
        return widget;
      },
      backgroundColor: Colors.transparent,
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
    );
  }

}
