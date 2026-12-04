import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_duel/app/bootstrap.dart';
import 'package:nexus_duel/app/router/app_router.dart';
import 'package:nexus_duel/features/home/presentation/home_screen.dart';

void main() {
  testWidgets('Bootstrap opens the home route inside the root scope', (
    tester,
  ) async {
    bootstrap();
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(HomeScreen));
    final router = ProviderScope.containerOf(context).read(appRouterProvider);
    expect(GoRouter.of(context), same(router));
    expect(router.routerDelegate.currentConfiguration.uri.path, '/');
    for (final label in [
      'NEXUS DUEL',
      'Combate Tático',
      'Em desenvolvimento',
      'Versão 0.1.0',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Small screen and enlarged text keep all labels reachable', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(280, 320);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    bootstrap();
    await tester.pumpAndSettle();
    final version = find.text('Versão 0.1.0');
    await tester.ensureVisible(version);
    expect(version.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
