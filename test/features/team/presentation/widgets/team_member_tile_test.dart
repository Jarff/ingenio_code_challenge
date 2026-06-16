import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:mocktail/mocktail.dart';

import '../../test_helpers.dart';

class MockTeamBloc extends Mock implements TeamBloc {}

void main() {
  testWidgets('renders member name and title', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: TeamMemberTile(
          member: testMember,
          onDelete: () {},
        ),
      ),
    );

    expect(find.text(testMember.fullName), findsOneWidget);
    expect(find.text(testMember.title), findsOneWidget);
  });

  testWidgets('tapping delete invokes onDelete callback', (tester) async {
    var deleteCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: TeamMemberTile(
          member: testMember,
          onDelete: () => deleteCalled = true,
        ),
      ),
    );

    await tester.tap(find.byKey(ValueKey('delete_${testMember.id}')));
    await tester.pump();

    expect(deleteCalled, isTrue);
  });
}
