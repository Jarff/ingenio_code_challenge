import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteTeamMember {
  const DeleteTeamMember(this._repository);
  final TeamRepository _repository;
  Future<List<TeamMember>> call(String id) => _repository.deleteTeamMember(id);
}
