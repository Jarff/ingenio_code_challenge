import 'package:ingeno_code_challenge/features/team/data/models/team_member_model.dart';

const testMember = TeamMemberModel(
  id: '1',
  firstName: 'Stephen',
  lastName: 'Brandon',
  title: 'Lead DevOps',
  bio: 'Bio text',
  avatarUrl: 'https://example.com/avatar.jpg',
);

const testMember2 = TeamMemberModel(
  id: '2',
  firstName: 'Sherrie',
  lastName: 'Chen',
  title: 'Chief Product Officer',
  bio: 'Another bio',
  avatarUrl: '',
);

TeamMemberModel testMemberModel({
  String id = '1',
  String firstName = 'Stephen',
  String lastName = 'Brandon',
  String title = 'Lead DevOps',
  String bio = 'Bio text',
  String avatarUrl = 'https://example.com/avatar.jpg',
}) {
  return TeamMemberModel(
    id: id,
    firstName: firstName,
    lastName: lastName,
    title: title,
    bio: bio,
    avatarUrl: avatarUrl,
  );
}
