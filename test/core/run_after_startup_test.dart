import 'package:docview/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('a route from a widget tap survives the splash screen', (tester) async {
    final router = GoRouter(
      initialLocation: '/splash',
      routes: [
        for (final path in ['/splash', '/onboarding', '/home', '/tools/scan'])
          GoRoute(path: path, builder: (_, _) => Scaffold(body: Text(path))),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    var runs = 0;
    runAfterStartup(router, () {
      runs++;
      router.push('/tools/scan');
    });
    await tester.pumpAndSettle();
    expect(find.text('/splash'), findsOneWidget);

    router.go('/onboarding');
    await tester.pumpAndSettle();
    expect(runs, 0);

    router.go('/home');
    await tester.pumpAndSettle();
    expect(find.text('/tools/scan'), findsOneWidget);
    expect(router.canPop(), isTrue);

    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('/home'), findsOneWidget);
    expect(runs, 1);
  });
}
