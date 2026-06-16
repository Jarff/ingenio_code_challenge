import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:ingeno_code_challenge/app/navigation/navigation.dart';
import 'package:ingeno_code_challenge/core/routes.dart';
import 'package:injectable/injectable.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

@singleton
class AppRouter {
  final List<RouteProvider> _providers;
  late final GoRouter delegate;

  AppRouter(this._providers) {
    delegate = GoRouter(
      routes: _providers.expand((provider) => provider.routes()).map((route) {
        final (path, builder) = route;
        return GoRoute(path: path, builder: (context, state) => builder(context, RouterState(state)));
      }).toList(),
      initialLocation: Routes.team,
      navigatorKey: rootNavigatorKey,
    );
  }

  void navigate(BuildContext context, String routeName, {Object? extra}) => context.push(routeName, extra: extra);
}
