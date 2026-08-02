import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mo/main.dart';

void main() {
  testWidgets('editor opens with the primary work areas', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MoApp());
    await tester.pump();

    expect(find.text('Mo 原型设计'), findsOneWidget);
    expect(find.text('组件库'), findsOneWidget);
    expect(find.text('基础元素'), findsOneWidget);
    expect(find.text('页面 1'), findsOneWidget);
  });
}
