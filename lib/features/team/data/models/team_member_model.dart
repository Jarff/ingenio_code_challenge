import 'package:ingeno_code_challenge/features/team/domain/domain.dart';

class TeamMemberModel extends TeamMember {
  const TeamMemberModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.title,
    required super.bio,
    required super.avatarUrl,
  });

  @override
  String get fullName => '$firstName $lastName';

  @override
  String get initials => '${firstName[0]}${lastName[0]}';

  factory TeamMemberModel.fromJson(Map<String, dynamic> json) => TeamMemberModel(
    id: json['id'],
    firstName: json['firstName'],
    lastName: json['lastName'],
    title: json['title'],
    bio: json['bio'],
    avatarUrl: json['avatar'],
  );
  @override
  List<Object?> get props => [id, firstName, lastName, title, bio, avatarUrl];
}
