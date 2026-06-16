import 'package:equatable/equatable.dart';

abstract class TeamMember extends Equatable {
  const TeamMember({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.title,
    required this.bio,
    required this.avatarUrl,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String title;
  final String bio;
  final String avatarUrl;

  String get fullName;
  String get initials;
}
