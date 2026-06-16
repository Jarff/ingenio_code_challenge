import 'package:ingeno_code_challenge/app/navigation/route_provider.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:injectable/injectable.dart';

@module
abstract class AppModule {
  @lazySingleton
  List<RouteProvider> routeProviders() {
    return [TeamRouteProvider()];
  }
}
