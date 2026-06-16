import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';

void main() {
  test('fromJson maps avatar field to avatarUrl', () {
    final model = TeamMemberModel.fromJson({
      'id': '1',
      'firstName': 'Stephen',
      'lastName': 'Brandon',
      'title': 'Lead DevOps',
      'bio': 'Bio text',
      'avatar': 'https://example.com/pic.jpg',
    });

    expect(model.id, '1');
    expect(model.avatarUrl, 'https://example.com/pic.jpg');
    expect(model.fullName, 'Stephen Brandon');
    expect(model.initials, 'SB');
  });
}
