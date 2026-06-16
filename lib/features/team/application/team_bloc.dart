import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:injectable/injectable.dart';

part 'team_event.dart';
part 'team_state.dart';

@injectable
class TeamBloc extends Bloc<TeamEvent, TeamState> {
  TeamBloc(this._getTeamMembers, this._deleteTeamMember) : super(const TeamLoading()) {
    on<TeamInitialized>(_onInitialized);
    on<TeamMemberDeleted>(_onMemberDeleted);
  }
  final GetTeamMembers _getTeamMembers;
  final DeleteTeamMember _deleteTeamMember;

  Future<void> _onInitialized(TeamInitialized event, Emitter<TeamState> emit) async {
    emit(const TeamLoading());
    try {
      final members = await _getTeamMembers();
      emit(TeamLoaded(members));
    } catch (e) {
      emit(TeamFailure(e.toString()));
    }
  }

  Future<void> _onMemberDeleted(
    TeamMemberDeleted event,
    Emitter<TeamState> emit,
  ) async {
    try {
      final members = await _deleteTeamMember(event.memberId);
      emit(TeamLoaded(members));
    } catch (e) {
      emit(TeamFailure(e.toString()));
    }
  }

  void deleteTeamMember(String id) {
    add(TeamMemberDeleted(id));
  }
}
