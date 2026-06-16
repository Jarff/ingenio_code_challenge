import 'package:flutter/widgets.dart';
import 'package:ingeno_code_challenge/app/navigation/app_router.dart';

/// [AppRouterWidget] serves as a way to obtain
/// the [AppRouter] instance from the [BuildContext].
class AppRouterWidget extends InheritedWidget {
  final AppRouter appRouter;

  const AppRouterWidget({super.key, required this.appRouter, required super.child});

  @override
  bool updateShouldNotify(covariant AppRouterWidget oldWidget) {
    return oldWidget.appRouter != appRouter;
  }

  static AppRouter of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppRouterWidget>()!.appRouter;
  }
}
