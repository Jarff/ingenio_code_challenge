import 'package:flutter/material.dart';
import 'package:ingeno_code_challenge/app/app.dart';
import 'package:ingeno_code_challenge/inject/app_injector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(EntryPoint());
}
