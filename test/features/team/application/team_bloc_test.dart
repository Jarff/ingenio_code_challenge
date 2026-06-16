import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:mocktail/mocktail.dart';

import '../test_helpers.dart';

class MockGetTeamMembers extends Mock implements GetTeamMembers {}

class MockDeleteTeamMember extends Mock implements DeleteTeamMember {}

void main() {
  late MockGetTeamMembers getTeamMembers;
  late MockDeleteTeamMember deleteTeamMember;

  setUp(() {
    getTeamMembers = MockGetTeamMembers();
    deleteTeamMember = MockDeleteTeamMember();
  });

  blocTest<TeamBloc, TeamState>(
    'emits [TeamLoading, TeamLoaded] when TeamInitialized succeeds',
    build: () => TeamBloc(getTeamMembers, deleteTeamMember),
    act: (bloc) => bloc.add(TeamInitialized()),
    setUp: () {
      when(() => getTeamMembers()).thenAnswer((_) async => [testMember]);
    },
    expect: () => [
      const TeamLoading(),
      TeamLoaded([testMember]),
    ],
  );

  blocTest<TeamBloc, TeamState>(
    'emits TeamFailure when TeamInitialized fails',
    build: () => TeamBloc(getTeamMembers, deleteTeamMember),
    act: (bloc) => bloc.add(TeamInitialized()),
    setUp: () {
      when(() => getTeamMembers()).thenThrow(Exception('load failed'));
    },
    expect: () => [
      const TeamLoading(),
      const TeamFailure('Exception: load failed'),
    ],
  );

  blocTest<TeamBloc, TeamState>(
    'emits TeamLoaded with fewer members after delete',
    build: () => TeamBloc(getTeamMembers, deleteTeamMember),
    seed: () => TeamLoaded([testMember, testMember2]),
    act: (bloc) => bloc.add(TeamMemberDeleted('1')),
    setUp: () {
      when(() => deleteTeamMember('1')).thenAnswer((_) async => [testMember2]);
    },
    expect: () => [
      TeamLoaded([testMember2]),
    ],
  );

  blocTest<TeamBloc, TeamState>(
    'emits TeamFailure when delete fails',
    build: () => TeamBloc(getTeamMembers, deleteTeamMember),
    seed: () => TeamLoaded([testMember]),
    act: (bloc) => bloc.add(TeamMemberDeleted('1')),
    setUp: () {
      when(() => deleteTeamMember('1')).thenThrow(Exception('delete failed'));
    },
    expect: () => [
      const TeamFailure('Exception: delete failed'),
    ],
  );
}
