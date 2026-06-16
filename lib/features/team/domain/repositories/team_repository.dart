import 'package:ingeno_code_challenge/features/team/domain/domain.dart';

abstract class TeamRepository {
  Future<List<TeamMember>> getTeamMembers();
  Future<List<TeamMember>> deleteTeamMember(String id);
}
