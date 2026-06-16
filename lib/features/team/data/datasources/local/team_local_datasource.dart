import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:ingeno_code_challenge/features/team/data/data.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TeamLocalDataSource {
  static const _assetPath = 'assets/data/team.json';

  Future<List<TeamMemberModel>> loadTeamMembers() async {
    await Future.delayed(const Duration(seconds: 2));

    final jsonString = await rootBundle.loadString(_assetPath);
    final list = json.decode(jsonString) as List<dynamic>;

    return list.map((row) => TeamMemberModel.fromJson(row as Map<String, dynamic>)).toList();
  }
}
