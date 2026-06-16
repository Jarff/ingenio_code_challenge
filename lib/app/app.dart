import 'package:flutter/material.dart';
import 'package:ingeno_code_challenge/app/navigation/navigation.dart';
import 'package:ingeno_code_challenge/inject/app_injector.dart';

class EntryPoint extends StatelessWidget {
  EntryPoint({super.key});

  final AppRouter _router = getIt();

  @override
  Widget build(BuildContext context) {
    return AppRouterWidget(
      appRouter: _router,
      child: MainApp(config: _router.delegate),
    );
  }
}

class MainApp extends StatelessWidget {
  final RouterConfig<Object>? config;

  const MainApp({super.key, this.config});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: config,
    );
  }
}
