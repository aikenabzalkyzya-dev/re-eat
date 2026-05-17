import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:re_eat/core/app.dart';
import 'package:re_eat/widgets/reeat_logo.dart';

void main() {
  testWidgets('RE-EAT logo renders', (tester) async {
    await tester.pumpWidget(
      const AppProviders(
        child: MaterialApp(home: Scaffold(body: ReEatLogo())),
      ),
    );
    expect(find.text('RE-EAT'), findsOneWidget);
    expect(find.text('🌱'), findsOneWidget);
  });

  testWidgets('AppProviders builds', (tester) async {
    await tester.pumpWidget(
      const AppProviders(
        child: MaterialApp(home: Scaffold(body: Text('RE-EAT MVP'))),
      ),
    );
    expect(find.text('RE-EAT MVP'), findsOneWidget);
  });
}
