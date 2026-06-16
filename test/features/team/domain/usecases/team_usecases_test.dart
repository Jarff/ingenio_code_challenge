import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:mocktail/mocktail.dart';

import '../../test_helpers.dart';

class MockTeamRepository extends Mock implements TeamRepository {}

void main() {
  late MockTeamRepository repository;

  setUp(() {
    repository = MockTeamRepository();
  });

  group('GetTeamMembers', () {
    late GetTeamMembers getTeamMembers;

    setUp(() {
      getTeamMembers = GetTeamMembers(repository);
    });

    test('call delegates to repository.getTeamMembers', () async {
      when(() => repository.getTeamMembers()).thenAnswer((_) async => [testMember]);

      final result = await getTeamMembers();

      expect(result, [testMember]);
      verify(() => repository.getTeamMembers()).called(1);
    });
  });

  group('DeleteTeamMember', () {
    late DeleteTeamMember deleteTeamMember;

    setUp(() {
      deleteTeamMember = DeleteTeamMember(repository);
    });

    test('call delegates to repository.deleteTeamMember', () async {
      when(() => repository.deleteTeamMember('1')).thenAnswer((_) async => [testMember2]);

      final result = await deleteTeamMember('1');

      expect(result, [testMember2]);
      verify(() => repository.deleteTeamMember('1')).called(1);
    });
  });
}
