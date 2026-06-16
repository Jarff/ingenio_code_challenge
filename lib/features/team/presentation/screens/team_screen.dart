import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ingeno_code_challenge/features/team/application/application.dart';
import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:ingeno_code_challenge/features/team/presentation/widgets/widgets.dart';
import 'package:ingeno_code_challenge/inject/app_injector.dart';
import 'package:ingeno_code_challenge/shared/presentation/widgets/widgets.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TeamBloc>()..add(TeamInitialized()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Team Members'),
          backgroundColor: Color(0xFFF0F0F0),
          surfaceTintColor: Colors.transparent,
        ),
        backgroundColor: Color(0xFFF0F0F0),
        body: const Padding(
          padding: EdgeInsets.all(10.0),
          child: TeamView(),
        ),
      ),
    );
  }
}

class TeamView extends StatelessWidget {
  const TeamView({super.key});

  Widget _buildTeamList(List<TeamMember> members) {
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 10),
      itemBuilder: (context, index) => TeamMemberTile(
        key: ValueKey(members[index].id),
        member: members[index],
        onDelete: () => context.read<TeamBloc>().deleteTeamMember(members[index].id),
      ),
      itemCount: members.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeamBloc, TeamState>(
      builder: (context, state) {
        return switch (state) {
          TeamLoading() => LoadingWidget(),
          TeamLoaded(:final members) when members.isEmpty => const Center(child: Text('No members found')),
          TeamLoaded(:final members) => _buildTeamList(members),
          TeamFailure(:final message) => Center(child: Text(message)),
        };
      },
    );
  }
}
