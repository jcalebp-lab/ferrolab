import 'package:ferrolab/features/knowledge/learn_tools.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> _pump(WidgetTester tester, Widget w) async {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(await harness(Scaffold(body: w)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('regla de la palanca: muestra la fórmula y el resultado de la API', (tester) async {
    await _pump(tester, const LeverRuleTab());
    expect(find.byKey(const Key('leverRegion')), findsOneWidget);
    expect(find.textContaining('(0.450 − 0.022) / (0.760 − 0.022) = 0.580'), findsOneWidget);
    expect(find.text('58.0 %'), findsOneWidget); // perlita
    expect(find.text('42.0 %'), findsOneWidget); // ferrita proeutectoide
  });

  testWidgets('Ms y Mf: Andrews término a término y Koistinen–Marburger', (tester) async {
    await _pump(tester, const MsMfTab());
    expect(find.text('Ms = 325.9 °C'), findsOneWidget);
    expect(find.text('− 190.3'), findsOneWidget);
    expect(find.text('-92.8 °C'), findsOneWidget); // Mf (99 %)
    expect(find.byKey(const Key('msQuench')), findsOneWidget);
    expect(find.text('AISI 1045'), findsOneWidget);
  });

  testWidgets('ejercicios TTT: responder marca acierto o error y explica', (tester) async {
    await _pump(tester, const TttExercisesTab());
    expect(find.byKey(const Key('tttEx0')), findsOneWidget);
    expect(find.textContaining('Aciertos: 0 de 0'), findsOneWidget);
    await tester.tap(find.byKey(const Key('tttEx0Opt0')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Aciertos:'), findsOneWidget);
    expect(find.textContaining('de 1 respondidas'), findsOneWidget);
    expect(find.textContaining('el modelo calcula'), findsOneWidget);
  });
}
