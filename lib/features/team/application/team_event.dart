part of 'team_bloc.dart';

sealed class TeamEvent {}

final class TeamInitialized extends TeamEvent {}

final class TeamMemberDeleted extends TeamEvent {
  TeamMemberDeleted(this.memberId);

  final String memberId;
}
