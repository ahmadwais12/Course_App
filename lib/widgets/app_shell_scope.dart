import 'package:flutter/material.dart';

/// Marks pages that are already wrapped by [UnifiedAppShell].
class AppShellScope extends InheritedWidget {
  const AppShellScope({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppShellScope>() != null;

  @override
  bool updateShouldNotify(covariant AppShellScope oldWidget) => false;
}
