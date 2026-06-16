import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';
import 'package:mocktail/mocktail.dart';

import '../../test_helpers.dart';

class MockTeamBloc extends Mock implements TeamBloc {}

void main() {
  late MockTeamBloc bloc;

  setUp(() {
    bloc = MockTeamBloc();
    when(() => bloc.close()).thenAnswer((_) async {});
    when(() => bloc.stream).thenAnswer((_) => const Stream.empty());
  });

  Widget buildSubject(TeamState state) {
    when(() => bloc.state).thenReturn(state);

    return MaterialApp(
      home: BlocProvider<TeamBloc>.value(
        value: bloc,
        child: const TeamView(),
      ),
    );
  }

  testWidgets('shows loading indicator when state is TeamLoading', (tester) async {
    await tester.pumpWidget(buildSubject(const TeamLoading()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows empty message when members list is empty', (tester) async {
    await tester.pumpWidget(buildSubject(const TeamLoaded([])));

    expect(find.text('No members found'), findsOneWidget);
  });

  testWidgets('shows team members when loaded', (tester) async {
    await tester.pumpWidget(buildSubject(TeamLoaded([testMember])));

    expect(find.text(testMember.fullName), findsOneWidget);
    expect(find.text(testMember.title), findsOneWidget);
  });

  testWidgets('tapping delete calls bloc.deleteTeamMember', (tester) async {
    await tester.pumpWidget(buildSubject(TeamLoaded([testMember])));

    await tester.tap(find.byKey(ValueKey('delete_${testMember.id}')));
    await tester.pump();

    verify(() => bloc.deleteTeamMember(testMember.id)).called(1);
  });

  testWidgets('shows failure message when state is TeamFailure', (tester) async {
    await tester.pumpWidget(buildSubject(const TeamFailure('Something went wrong')));

    expect(find.text('Something went wrong'), findsOneWidget);
  });
}
