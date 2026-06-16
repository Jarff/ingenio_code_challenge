import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:mocktail/mocktail.dart';

import '../../test_helpers.dart';

class MockTeamLocalDataSource extends Mock implements TeamLocalDataSource {}

void main() {
  late MockTeamLocalDataSource dataSource;
  late TeamRepositoryImpl repository;

  setUp(() {
    dataSource = MockTeamLocalDataSource();
    repository = TeamRepositoryImpl(dataSource);
  });

  test('getTeamMembers loads from datasource once and caches', () async {
    when(() => dataSource.loadTeamMembers()).thenAnswer(
      (_) async => [testMemberModel(), testMemberModel(id: '2', firstName: 'Sherrie', lastName: 'Chen')],
    );

    final first = await repository.getTeamMembers();
    final second = await repository.getTeamMembers();

    expect(first.length, 2);
    expect(second, first);
    verify(() => dataSource.loadTeamMembers()).called(1);
  });

  test('deleteTeamMember removes member by id', () async {
    when(() => dataSource.loadTeamMembers()).thenAnswer(
      (_) async => [
        testMemberModel(id: '1'),
        testMemberModel(id: '2', firstName: 'Sherrie', lastName: 'Chen'),
      ],
    );

    final result = await repository.deleteTeamMember('1');

    expect(result.length, 1);
    expect(result.first.id, '2');
  });
}
