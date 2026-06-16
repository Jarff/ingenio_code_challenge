import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTeamMembers {
  const GetTeamMembers(this._repository);
  final TeamRepository _repository;
  Future<List<TeamMember>> call() => _repository.getTeamMembers();
}
