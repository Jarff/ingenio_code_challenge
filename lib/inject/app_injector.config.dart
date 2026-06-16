// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:ingeno_code_challenge/app/navigation/app_router.dart' as _i212;
import 'package:ingeno_code_challenge/app/navigation/navigation.dart' as _i247;
import 'package:ingeno_code_challenge/app/navigation/route_provider.dart'
    as _i558;
import 'package:ingeno_code_challenge/features/team/application/team_bloc.dart'
    as _i213;
import 'package:ingeno_code_challenge/features/team/data/data.dart' as _i630;
import 'package:ingeno_code_challenge/features/team/data/datasources/local/team_local_datasource.dart'
    as _i97;
import 'package:ingeno_code_challenge/features/team/data/repositories/team_repository_impl.dart'
    as _i418;
import 'package:ingeno_code_challenge/features/team/domain/domain.dart'
    as _i570;
import 'package:ingeno_code_challenge/features/team/domain/usecases/delete_team_member.dart'
    as _i73;
import 'package:ingeno_code_challenge/features/team/domain/usecases/get_team_members.dart'
    as _i277;
import 'package:ingeno_code_challenge/inject/modules/app_module.dart' as _i1063;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.lazySingleton<_i97.TeamLocalDataSource>(
      () => _i97.TeamLocalDataSource(),
    );
    gh.lazySingleton<List<_i558.RouteProvider>>(
      () => appModule.routeProviders(),
    );
    gh.lazySingleton<_i570.TeamRepository>(
      () => _i418.TeamRepositoryImpl(gh<_i630.TeamLocalDataSource>()),
    );
    gh.singleton<_i212.AppRouter>(
      () => _i212.AppRouter(gh<List<_i247.RouteProvider>>()),
    );
    gh.factory<_i73.DeleteTeamMember>(
      () => _i73.DeleteTeamMember(gh<_i570.TeamRepository>()),
    );
    gh.factory<_i277.GetTeamMembers>(
      () => _i277.GetTeamMembers(gh<_i570.TeamRepository>()),
    );
    gh.factory<_i213.TeamBloc>(
      () => _i213.TeamBloc(
        gh<_i570.GetTeamMembers>(),
        gh<_i570.DeleteTeamMember>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i1063.AppModule {}
