import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_duel/app/router/app_router.dart';
import 'package:nexus_duel/app/theme/app_theme.dart';

class NexusDuelApp extends ConsumerWidget {
  const NexusDuelApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'NEXUS DUEL',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
