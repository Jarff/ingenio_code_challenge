import 'package:flutter/material.dart';
import 'package:ingeno_code_challenge/features/team/domain/domain.dart';
import 'package:ingeno_code_challenge/features/team/presentation/presentation.dart';

class TeamMemberTile extends StatelessWidget {
  const TeamMemberTile({super.key, required this.member, required this.onDelete});
  final TeamMember member;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 16,
              children: [
                Row(
                  spacing: 16,
                  children: [
                    TeamMemberAvatar(imageUrl: member.avatarUrl, initials: member.initials),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            '${member.firstName} ${member.lastName}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            member.title,
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(
                  member.bio,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            key: ValueKey('delete_${member.id}'),
            onPressed: onDelete,
            icon: Icon(Icons.delete_outline),
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
