import 'package:flutter/material.dart';

/// On modal sheets: while the keyboard is open and a field has focus, back unfocuses only.
class SheetKeyboardBackScope extends StatelessWidget {
  const SheetKeyboardBackScope({super.key, required this.child});

  final Widget child;

  static bool fieldHasPrimaryFocus() {
    final focus = FocusManager.instance.primaryFocus;
    if (focus == null || !focus.hasFocus) return false;
    final ctx = focus.context;
    if (ctx == null) return false;
    return ctx.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  static bool keyboardOpen(BuildContext context) {
    return MediaQuery.viewInsetsOf(context).bottom > 0;
  }

  /// When true, system back should unfocus only (do not pop the route/sheet).
  static bool shouldDeferPopForKeyboard(BuildContext context) {
    return keyboardOpen(context) && fieldHasPrimaryFocus();
  }

  @override
  Widget build(BuildContext context) {
    final deferPop = shouldDeferPopForKeyboard(context);
    return PopScope(
      canPop: !deferPop,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (shouldDeferPopForKeyboard(context)) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: child,
    );
  }
}
