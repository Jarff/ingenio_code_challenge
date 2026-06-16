import 'package:ingeno_code_challenge/app/navigation/route_provider.dart';
import 'package:ingeno_code_challenge/core/routes.dart';
import 'package:ingeno_code_challenge/features/team/presentation/presentation.dart';

class TeamRouteProvider extends RouteProvider {
  @override
  Iterable<(String, RouteBuilder)> routes() {
    return [(Routes.team, (context, params) => const TeamScreen())];
  }
}
