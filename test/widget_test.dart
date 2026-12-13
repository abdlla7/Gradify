import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gradify/config/env_config.dart';
import 'package:gradify/main.dart';

void main() {
  test('EnvConfig reports unconfigured when dart-defines are omitted', () {
    expect(EnvConfig.isSupabaseConfigured, isFalse);
  });

  testWidgets('MyApp displays configuration guidance when unconfigured', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp(supabaseConfigured: false));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.textContaining('SUPABASE_URL'), findsOneWidget);
  });
}
