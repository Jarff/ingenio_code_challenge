import 'package:ingeno_code_challenge/features/team/data/data.dart';
import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TeamRepository)
class TeamRepositoryImpl implements TeamRepository {
  TeamRepositoryImpl(this._localDataSource);

  final TeamLocalDataSource _localDataSource;
  List<TeamMember> _cachedMembers = [];

  @override
  Future<List<TeamMember>> getTeamMembers() async {
    if (_cachedMembers.isNotEmpty) return List.unmodifiable(_cachedMembers);
    final models = await _localDataSource.loadTeamMembers();
    _cachedMembers = models;
    return List.unmodifiable(_cachedMembers);
  }

  @override
  Future<List<TeamMember>> deleteTeamMember(String id) async {
    final members = await getTeamMembers();
    _cachedMembers = members.where((m) => m.id != id).toList();
    return List.unmodifiable(_cachedMembers);
  }
}
