import 'package:ferrolab/features/results/results_screen.dart';
import 'package:ferrolab/features/simulation/protocol_panels.dart';
import 'package:ferrolab/features/simulation/wizard_screens.dart';
import 'package:ferrolab/shared/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('selector muestra los 3 materiales del catálogo', (tester) async {
    await tester.pumpWidget(await harness(const MaterialStepScreen()));
    await tester.pumpAndSettle();
    expect(find.text('AISI 1045'), findsOneWidget);
    expect(find.text('AISI 8620'), findsOneWidget);
    expect(find.text('ASTM A48 Clase 35'), findsOneWidget);
    expect(find.text('Fundición gris'), findsOneWidget);
  });

  testWidgets('sin red: mensaje de reintento, no limitación científica', (tester) async {
    await tester.pumpWidget(await harness(const MaterialStepScreen(), offline: true));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sin conexión al motor'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testWidgets('resultado sin evidencia: «—» y «No estimable», nunca 0', (tester) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final r = SimulationResultDto.fromJson(fixture('sim_quench_850'));
    await tester.pumpWidget(await harness(Scaffold(body: ResultsBody(result: r))));
    await tester.pumpAndSettle();
    expect(find.text('—'), findsNWidgets(5));
    expect(find.text('No estimable con la evidencia actual'), findsNWidgets(5));
    expect(find.textContaining('HRC'), findsNothing);
    expect(find.textContaining('Aún no tenemos una micrografía verificada'), findsWidgets);
    expect(find.textContaining('Herramienta educativa'), findsWidgets);
  });

  testWidgets('localización EN en resultados', (tester) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final r = SimulationResultDto.fromJson(fixture('sim_a48c35_austemper_en'));
    await tester.pumpWidget(await harness(Scaffold(body: ResultsBody(result: r)), locale: 'en'));
    await tester.pumpAndSettle();
    expect(find.text('Not estimable from current evidence'), findsNWidgets(5));
    expect(find.text('Learning only'), findsOneWidget);
  });

  testWidgets('dato publicado: se muestra con unidad, nivel y fuente', (tester) async {
    // Hecho SINTÉTICO de formato (no metalurgia) para comprobar el renderizado de la tarjeta.
    final q = QuantityResult(
      code: QuantityCode.hardness,
      single: ResultFact(value: 123, unit: 'HV', method: 'synthetic', evidenceKind: EvidenceKind.measured,
          evidenceLevel: EvidenceLevel.validated, sourceIds: const ['src_test']),
      level: EvidenceLevel.validated,
      reason: 'ok',
    );
    await tester.pumpWidget(await harness(Scaffold(body: ResultFactCard(q: q))));
    await tester.pumpAndSettle();
    expect(find.text('123 HV'), findsOneWidget);
    expect(find.text('Validado'), findsOneWidget);
    expect(find.textContaining('src_test'), findsOneWidget);
  });

  test('porcentajes redondeados suman 100 (resto mayor) y sin falsa precisión', () {
    expect(roundPercents([.366, .595, .039]), [37, 59, 4]);
    expect(roundPercents([.366, .595, .039], step: 5), [35, 60, 5]);
    expect(roundPercents([1 / 3, 1 / 3, 1 / 3]).reduce((a, b) => a + b), 100);
  });

  testWidgets('resumen: se escribe con las cifras calculadas y el protocolo queda como referencia', (tester) async {
    final r = SimulationResultDto.fromJson(fixture('sim_quench_845_model'));
    await tester.pumpWidget(await harness(Scaffold(body: ResultsBody(result: r))));
    await tester.pumpAndSettle();
    final txt = tester.widget<Text>(find.byKey(const Key('computedOutcome'))).data!;
    expect(txt, contains('Martensita'));
    expect(txt, contains('HRC'));
    expect(find.textContaining('Lo que indica la fuente del protocolo'), findsOneWidget);
    expect(find.textContaining('src_li_1998'), findsNothing); // sin códigos internos
  });

  testWidgets('ParamField: acepta coma decimal y un cambio externo borra el error', (tester) async {
    final param = ProtocolParam(key: 'hold_time', unit: 'min', min: 5, max: 7.5, ref: 6, basis: 'source',
        editable: true, outside: false);
    var v = 6.0;
    late StateSetter setParent;
    await tester.pumpWidget(await harness(Scaffold(body: StatefulBuilder(builder: (c, s) {
      setParent = s;
      return ParamField(fieldKey: 'holdField', label: 'Tiempo', icon: Icons.timer, param: param, value: v,
          unit: 'min', uiMax: 1440, onChanged: (x) => s(() => v = x ?? v));
    }))));
    await tester.enterText(find.byKey(const Key('holdField')), '7,5');
    await tester.pump();
    expect(v, 7.5);
    await tester.enterText(find.byKey(const Key('holdField')), '9999');
    await tester.pump();
    expect(find.byKey(const Key('holdFieldError')), findsOneWidget);
    // «Usar protocolo recomendado»: el valor cambia desde fuera, el texto se repone y el error desaparece.
    setParent(() => v = 6);
    await tester.pump();
    expect(find.byKey(const Key('holdFieldError')), findsNothing);
    expect(find.widgetWithText(TextField, '6'), findsOneWidget);
  });
}
