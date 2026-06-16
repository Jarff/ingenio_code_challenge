part of 'team_bloc.dart';

sealed class TeamState extends Equatable {
  const TeamState();
}

final class TeamLoading extends TeamState {
  const TeamLoading();

  @override
  List<Object?> get props => [];
}

final class TeamLoaded extends TeamState {
  const TeamLoaded(this.members);
  final List<TeamMember> members;
  bool get isEmpty => members.isEmpty;

  @override
  List<Object?> get props => [members];
}

final class TeamFailure extends TeamState {
  const TeamFailure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
