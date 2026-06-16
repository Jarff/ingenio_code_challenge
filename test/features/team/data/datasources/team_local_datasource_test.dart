import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingeno_code_challenge/features/team/team.dart';

void main() {
  test('loadTeamMembers parses team.json after delay', () {
    FakeAsync().run((async) {
      TestWidgetsFlutterBinding.ensureInitialized();

      final dataSource = TeamLocalDataSource();
      var completed = false;

      dataSource.loadTeamMembers().then((members) {
        completed = true;
        expect(members, isNotEmpty);
        expect(members.first.firstName, isNotEmpty);
      });

      async.elapse(const Duration(seconds: 2));
      async.flushMicrotasks();

      expect(completed, isTrue);
    });
  });
}
