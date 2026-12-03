import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/l10n.dart';
import '../../app/providers.dart';
import '../../core/design_system/tokens.dart';
import '../../shared/models/models.dart';
import '../../shared/widgets/widgets.dart';
import '../results/diagrams.dart';

/// Herramientas de Aprender (D-43): regla de la palanca, Ms/Mf y ejercicios TTT.
/// Todos los números los calcula la API con las mismas constantes y modelos del simulador.

String _f3(double v) => v.toStringAsFixed(3);
String _pct(double v) => '${(v * 100).toStringAsFixed(1)} %';

// ============================================================================== regla de la palanca
class LeverRuleTab extends ConsumerStatefulWidget {
  const LeverRuleTab({super.key});
  @override
  ConsumerState<LeverRuleTab> createState() => _LeverRuleTabState();
}

class _LeverRuleTabState extends ConsumerState<LeverRuleTab> {
  double _c = 0.45;
  bool _inter = false;
  double _t = 750;
  Future<LeverDto>? _f;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final f = ref.read(repositoryProvider).lever(_c, temperature: _inter && _c < 0.76 ? _t : null);
    setState(() {
      _f = f;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return PageBody(maxWidth: 820, children: [
      Notice(t.learnLeverIntro, kind: 'info', icon: Icons.balance),
      const Gap(FlSpace.l),
      SectionCard(
        title: t.learnLeverInputs,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(t.learnLeverCarbon(_c.toStringAsFixed(2)), style: context.text.titleSmall),
          Slider(
            key: const Key('leverCarbon'),
            value: _c,
            max: 2.0,
            divisions: 200,
            label: '${_c.toStringAsFixed(2)} % C',
            onChanged: (v) => setState(() => _c = v),
            onChangeEnd: (_) => _load(),
          ),
          SwitchListTile(
            key: const Key('leverInter'),
            contentPadding: EdgeInsets.zero,
            title: Text(t.learnLeverInter),
            subtitle: Text(_c < 0.76 ? t.learnLeverInterHint : t.learnLeverInterHyper),
            value: _inter && _c < 0.76,
            onChanged: _c < 0.76
                ? (v) {
                    _inter = v;
                    _load();
                  }
                : null,
          ),
          if (_inter && _c < 0.76) ...[
            Text(t.learnLeverTemp(_t.toStringAsFixed(0)), style: context.text.titleSmall),
            Slider(
              value: _t,
              min: 727,
              max: 950,
              divisions: 223,
              label: '${_t.toStringAsFixed(0)} °C',
              onChanged: (v) => setState(() => _t = v),
              onChangeEnd: (_) => _load(),
            ),
          ],
        ]),
      ),
      const Gap(FlSpace.m),
      FutureBuilder<LeverDto>(
        future: _f,
        builder: (context, s) {
          if (s.hasError && !s.hasData) return ErrorView(error: s.error!, onRetry: _load);
          final r = s.data;
          if (r == null) return const Center(child: CircularProgressIndicator());
          return _LeverResult(r: r);
        },
      ),
      const Gap(FlSpace.m),
      Text(t.learnLeverSource, style: context.text.bodySmall),
    ]);
  }
}

class _LeverResult extends StatelessWidget {
  const _LeverResult({required this.r});
  final LeverDto r;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    String region(String k) => switch (k) {
          'ferrite' => t.learnRegionFerrite,
          'hypoeutectoid' => t.learnRegionHypo,
          'hypereutectoid' => t.learnRegionHyper,
          'ferrite_austenite' => t.learnRegionInter,
          'austenite' => t.learnRegionAustenite(fmtNum(r.a3)),
          _ => t.learnRegionNoAcm,
        };
    return SectionCard(
      title: t.learnLeverResult,
      icon: Icons.calculate_outlined,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(region(r.region), key: const Key('leverRegion')),
        for (final st in r.steps.where((s) => s.value != null)) ...[
          const Gap(FlSpace.m),
          _LeverStepView(st: st, austeniteCarbon: r.austeniteCarbon),
        ],
        if (r.phases.isNotEmpty) ...[
          const Gap(FlSpace.m),
          Text(r.temperature != null ? t.learnLeverPhasesAt(fmtNum(r.temperature!)) : t.learnLeverPhases,
              style: context.text.titleSmall),
          for (final e in r.phases.entries) KeyValue(t.constituent(e.key), _pct(e.value)),
        ],
        if (r.constituents != null) ...[
          const Gap(FlSpace.m),
          Text(t.learnLeverConstituents, style: context.text.titleSmall),
          for (final e in r.constituents!.entries) KeyValue(t.constituent(e.key), _pct(e.value)),
        ],
      ]),
    );
  }
}

class _LeverStepView extends StatelessWidget {
  const _LeverStepView({required this.st, this.austeniteCarbon});
  final LeverStep st;
  final double? austeniteCarbon;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final (left, right, title) = switch (st.key) {
      'phases' => (t.constituent('ferrite'), t.constituent('cementite'), t.learnStepPhases),
      'constituents' => (t.constituent('proeutectoid_ferrite'), t.constituent('pearlite'), t.learnStepConstituents),
      'constituents_hyper' => (t.constituent('pearlite'), t.constituent('proeutectoid_cementite'), t.learnStepHyper),
      _ => (t.constituent('ferrite'), t.constituent('austenite'), t.learnStepTie),
    };
    final c0 = st.c0!, ca = st.ca!, cb = st.cb!, w = st.value!;
    final target = st.phase == 'pearlite' && st.key == 'constituents_hyper' ? left : right;
    final formula = st.key == 'constituents_hyper'
        ? 'W($target) = (${_f3(cb)} − ${_f3(c0)}) / (${_f3(cb)} − ${_f3(ca)}) = ${_f3(w)}  →  ${_pct(w)}'
        : 'W($target) = (${_f3(c0)} − ${_f3(ca)}) / (${_f3(cb)} − ${_f3(ca)}) = ${_f3(w)}  →  ${_pct(w)}';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(title, style: context.text.titleSmall),
      const Gap(FlSpace.xs),
      SizedBox(
        height: 86,
        child: CustomPaint(
          painter: _LeverPainter(c0: c0, ca: ca, cb: cb, left: left, right: right,
              ink: context.text.bodyMedium?.color ?? Colors.black, accent: Theme.of(context).colorScheme.primary,
              text: context.text.labelSmall ?? const TextStyle(fontSize: 11)),
        ),
      ),
      const Gap(FlSpace.xs),
      SelectionArea(child: Text(formula, style: context.text.bodyMedium?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]))),
      Text(t.learnStepRemainder(st.key == 'constituents_hyper' ? right : left, _pct(1 - w)),
          style: context.text.bodySmall),
    ]);
  }
}

/// Palanca: línea de enlace de Ca a Cb, fulcro en C0. Cada fase pesa el brazo OPUESTO.
class _LeverPainter extends CustomPainter {
  _LeverPainter({required this.c0, required this.ca, required this.cb, required this.left, required this.right,
      required this.ink, required this.accent, required this.text});
  final double c0, ca, cb;
  final String left, right;
  final Color ink, accent;
  final TextStyle text;

  double _w = 0;

  void _label(Canvas c, String s, Offset at, {bool center = true, Color? color}) {
    final tp = TextPainter(text: TextSpan(text: s, style: text.copyWith(color: color ?? ink)),
        textDirection: TextDirection.ltr, maxLines: 1)
      ..layout();
    final dx = center ? at.dx - tp.width / 2 : at.dx;
    tp.paint(c, Offset(dx.clamp(0, math.max(0, _w - tp.width)), at.dy - tp.height / 2));
  }

  @override
  void paint(Canvas canvas, Size size) {
    _w = size.width;
    const pad = 24.0;
    final w = size.width - 2 * pad;
    double x(double c) => pad + (c - ca) / (cb - ca) * w;
    final y = 40.0;
    final line = Paint()
      ..color = ink
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(x(ca), y), Offset(x(cb), y), line);
    final arm = Paint()
      ..color = accent
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(x(ca), y), Offset(x(c0), y), arm..color = accent.withValues(alpha: .45));
    final tri = Path()
      ..moveTo(x(c0), y + 3)
      ..lineTo(x(c0) - 8, y + 17)
      ..lineTo(x(c0) + 8, y + 17)
      ..close();
    canvas.drawPath(tri, Paint()..color = accent);
    for (final (c, name) in [(ca, left), (cb, right)]) {
      canvas.drawCircle(Offset(x(c), y), 5, Paint()..color = ink);
      _label(canvas, name, Offset(x(c), 10));
      _label(canvas, '${_f3(c)} % C', Offset(x(c), 24));
    }
    _label(canvas, 'C0 = ${_f3(c0)} % C', Offset(x(c0), y + 30), color: accent);
  }

  @override
  bool shouldRepaint(covariant _LeverPainter o) => o.c0 != c0 || o.ca != ca || o.cb != cb || o.ink != ink;
}

// ============================================================================== Ms y Mf
class MsMfTab extends ConsumerStatefulWidget {
  const MsMfTab({super.key});
  @override
  ConsumerState<MsMfTab> createState() => _MsMfTabState();
}

class _MsMfTabState extends ConsumerState<MsMfTab> {
  static const _max = {'C': 1.0, 'Mn': 2.0, 'Si': 2.0, 'Ni': 5.0, 'Cr': 5.0, 'Mo': 1.5};
  final Map<String, double> _comp = {'C': 0.45, 'Mn': 0.75, 'Si': 0, 'Ni': 0, 'Cr': 0, 'Mo': 0};
  double _quench = 20;
  String? _preset;
  Future<MsDto>? _f;

  @override
  void initState() {
    super.initState();
    _f = _initial();
  }

  /// Empieza con la composición nominal del primer material (la misma que usa el simulador), no con cifras propias.
  Future<MsDto> _initial() async {
    try {
      final ps = await ref.read(learnPresetsProvider.future);
      if (ps.isNotEmpty && _preset == null) {
        _apply(ps.first);
        if (mounted) setState(() {});
      }
    } catch (_) {/* sin catálogo: se queda la composición de partida */}
    return ref.read(repositoryProvider).msMf(_comp, quench: _quench);
  }

  void _apply(LearnPreset p) {
    _preset = p.materialId;
    for (final k in _comp.keys) {
      _comp[k] = (p.composition[k] ?? 0).clamp(0, _max[k]!).toDouble();
    }
  }

  void _load() {
    final f = ref.read(repositoryProvider).msMf(_comp, quench: _quench);
    setState(() {
      _f = f;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final presets = ref.watch(learnPresetsProvider).value ?? const <LearnPreset>[];
    return PageBody(maxWidth: 820, children: [
      Notice(t.learnMsIntro, kind: 'info', icon: Icons.ac_unit),
      const Gap(FlSpace.l),
      SectionCard(
        title: t.learnMsComposition,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Wrap(spacing: FlSpace.s, runSpacing: FlSpace.xs, children: [
            for (final p in presets)
              ChoiceChip(
                label: Text(p.name),
                selected: _preset == p.materialId,
                onSelected: (_) {
                  _apply(p);
                  _load();
                },
              ),
          ]),
          if (presets.isNotEmpty) Text(t.learnMsPresetNote, style: context.text.bodySmall),
          const Gap(FlSpace.s),
          for (final el in _comp.keys) ...[
            Text('$el = ${_comp[el]!.toStringAsFixed(2)} %', style: context.text.titleSmall),
            Slider(
              key: Key('ms$el'),
              value: _comp[el]!,
              max: _max[el]!,
              divisions: (_max[el]! * 100).round(),
              label: '${_comp[el]!.toStringAsFixed(2)} %',
              onChanged: (v) => setState(() {
                _comp[el] = v;
                _preset = null;
              }),
              onChangeEnd: (_) => _load(),
            ),
          ],
          Text(t.learnMsQuench(_quench.toStringAsFixed(0)), style: context.text.titleSmall),
          Slider(
            value: _quench,
            min: -100,
            max: 500,
            divisions: 120,
            label: '${_quench.toStringAsFixed(0)} °C',
            onChanged: (v) => setState(() => _quench = v),
            onChangeEnd: (_) => _load(),
          ),
        ]),
      ),
      const Gap(FlSpace.m),
      FutureBuilder<MsDto>(
        future: _f,
        builder: (context, s) {
          if (s.hasError && !s.hasData) return ErrorView(error: s.error!, onRetry: _load);
          final r = s.data;
          if (r == null) return const Center(child: CircularProgressIndicator());
          return _MsResult(r: r);
        },
      ),
      const Gap(FlSpace.m),
      Text(t.learnMsSource, style: context.text.bodySmall),
    ]);
  }
}

class _MsResult extends StatelessWidget {
  const _MsResult({required this.r});
  final MsDto r;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    String sgn(double v) => v < 0 ? '− ${fmtNum(-v)}' : '+ ${fmtNum(v)}';
    return SectionCard(
      title: t.learnMsResult,
      icon: Icons.calculate_outlined,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('Ms = ${fmtNum(r.ms)} °C', key: const Key('msValue'), style: context.text.headlineSmall),
        const Gap(FlSpace.s),
        Text(t.learnMsSteps, style: context.text.titleSmall),
        KeyValue(t.learnMsBase, '539'),
        for (final e in r.terms)
          KeyValue('${e.element}: ${fmtNum(e.coef)} × ${e.wtPct.toStringAsFixed(2)}', sgn(e.contribution)),
        KeyValue('Ms', '${fmtNum(r.ms)} °C'),
        const Gap(FlSpace.m),
        Text(t.learnMsKm, style: context.text.titleSmall),
        KeyValue(t.learnMsM50, '${fmtNum(r.m50)} °C'),
        KeyValue(t.learnMsM90, '${fmtNum(r.m90)} °C'),
        KeyValue(t.learnMsMf, '${fmtNum(r.mf)} °C'),
        if (r.mfBelowRoom) ...[
          const Gap(FlSpace.s),
          Notice(t.learnMsMfBelow, kind: 'limitation', icon: Icons.thermostat),
        ],
        const Gap(FlSpace.m),
        SizedBox(
          height: 200,
          child: CustomPaint(
            painter: _KmPainter(ms: r.ms, quench: r.quench, ink: context.text.bodySmall?.color ?? Colors.grey,
                accent: Theme.of(context).colorScheme.primary,
                text: context.text.labelSmall ?? const TextStyle(fontSize: 11)),
          ),
        ),
        if (r.quench != null && r.martensite != null) ...[
          const Gap(FlSpace.s),
          Text(
            r.martensite == 0
                ? t.learnMsAboveMs(fmtNum(r.quench!))
                : t.learnMsAtQuench(fmtNum(r.quench!), _pct(r.martensite!), _pct(r.retained!)),
            key: const Key('msQuench'),
          ),
        ],
      ]),
    );
  }
}

/// Curva de Koistinen–Marburger: f = 1 − exp(−0,011·(Ms − T)) para T < Ms.
class _KmPainter extends CustomPainter {
  _KmPainter({required this.ms, required this.quench, required this.ink, required this.accent, required this.text});
  final double ms;
  final double? quench;
  final Color ink, accent;
  final TextStyle text;
  static const _alpha = 0.011; // el mismo α del motor (data.KM_ALPHA)

  void _label(Canvas c, String s, Offset at, {bool right = false}) {
    final tp = TextPainter(text: TextSpan(text: s, style: text.copyWith(color: ink)), textDirection: TextDirection.ltr)
      ..layout();
    tp.paint(c, Offset(right ? at.dx - tp.width : at.dx - tp.width / 2, at.dy - tp.height / 2));
  }

  @override
  void paint(Canvas canvas, Size size) {
    const l = 40.0, b = 24.0, tp = 8.0, r = 12.0;
    final tMax = (ms / 50).ceil() * 50.0 + 50, tMin = math.min(-100.0, ((ms - 460) / 50).floor() * 50.0);
    final plot = Rect.fromLTRB(l, tp, size.width - r, size.height - b);
    Offset map(double temp, double f) =>
        Offset(plot.left + (tMax - temp) / (tMax - tMin) * plot.width, plot.bottom - f * plot.height);
    final grid = Paint()
      ..color = ink.withValues(alpha: .2)
      ..strokeWidth = 1;
    for (var f = 0.0; f <= 1.0001; f += .25) {
      canvas.drawLine(map(tMax, f), map(tMin, f), grid);
      _label(canvas, '${(f * 100).round()} %', map(tMax, f) - const Offset(4, 0), right: true);
    }
    for (var x = tMax; x >= tMin; x -= 100) {
      _label(canvas, x.toStringAsFixed(0), map(x, 0) + const Offset(0, 12));
    }
    final path = Path()..moveTo(map(tMax, 0).dx, map(tMax, 0).dy);
    for (var x = tMax; x >= tMin; x -= 2) {
      final f = x >= ms ? 0.0 : 1 - math.exp(-_alpha * (ms - x));
      final o = map(x, f);
      path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(path, Paint()
      ..color = accent
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke);
    final msx = map(ms, 0);
    canvas.drawLine(Offset(msx.dx, plot.top), Offset(msx.dx, plot.bottom), grid..color = ink.withValues(alpha: .6));
    _label(canvas, 'Ms', Offset(msx.dx + 12, plot.top + 6));
    if (quench != null && quench! <= tMax && quench! >= tMin) {
      final f = quench! >= ms ? 0.0 : 1 - math.exp(-_alpha * (ms - quench!));
      final o = map(quench!, f);
      canvas.drawCircle(o, 5, Paint()..color = accent);
      _label(canvas, '${fmtNum(quench!)} °C', o + const Offset(0, -12));
    }
    canvas.drawRect(plot, Paint()
      ..color = ink.withValues(alpha: .35)
      ..style = PaintingStyle.stroke);
  }

  @override
  bool shouldRepaint(covariant _KmPainter o) => o.ms != ms || o.quench != quench || o.ink != ink;
}

// ============================================================================== ejercicios TTT
class TttExercisesTab extends ConsumerStatefulWidget {
  const TttExercisesTab({super.key});
  @override
  ConsumerState<TttExercisesTab> createState() => _TttExercisesTabState();
}

class _TttExercisesTabState extends ConsumerState<TttExercisesTab> {
  String _material = 'aisi_1045';
  int _seed = 1;
  final Map<int, int> _chosen = {};
  int? _focus;

  void _new({String? material}) => setState(() {
        if (material != null) _material = material;
        _seed = _seed % 9999 + 1;
        _chosen.clear();
        _focus = null;
      });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final set = ref.watch(tttExercisesProvider((_material, _seed)));
    return AsyncBody(
      value: set,
      onRetry: () => ref.invalidate(tttExercisesProvider((_material, _seed))),
      data: (s) {
        final focus = _focus ?? s.exercises.indexWhere((e) => e.kind == 'hold_quench');
        final fe = focus >= 0 && focus < s.exercises.length ? s.exercises[focus] : null;
        final path = fe != null && fe.kind == 'hold_quench'
            ? [(0.01, fe.num('temperature_c')!), (fe.num('hold_s')!, fe.num('temperature_c')!), (fe.num('hold_s')!, 20.0)]
            : <(double, double)>[];
        final d = DiagramDto(kind: 'TTT', curves: s.diagram.curves, lines: s.diagram.lines, userPath: path,
            runs: const [], grain: s.diagram.grain);
        final right = _chosen.entries.where((e) => s.exercises[e.key].answer == e.value).length;
        return PageBody(maxWidth: 820, children: [
          Notice(t.learnTttIntro, kind: 'info', icon: Icons.quiz_outlined),
          const Gap(FlSpace.m),
          Wrap(spacing: FlSpace.s, runSpacing: FlSpace.s, crossAxisAlignment: WrapCrossAlignment.center, children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'aisi_1045', label: Text('AISI 1045')),
                ButtonSegment(value: 'aisi_8620', label: Text('AISI 8620')),
              ],
              selected: {_material},
              onSelectionChanged: (v) => _new(material: v.first),
            ),
            OutlinedButton.icon(
              key: const Key('tttNew'),
              onPressed: _new,
              icon: const Icon(Icons.refresh),
              label: Text(t.learnTttNew),
            ),
          ]),
          const Gap(FlSpace.m),
          SectionCard(title: t.learnTttDiagram, child: TransformationDiagrams(diagrams: [d], exercise: true)),
          const Gap(FlSpace.m),
          Text(t.learnTttScore(right, _chosen.length, s.exercises.length), key: const Key('tttScore'),
              style: context.text.titleMedium),
          const Gap(FlSpace.s),
          for (final (i, e) in s.exercises.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: FlSpace.m),
              child: _ExerciseCard(
                index: i,
                e: e,
                chosen: _chosen[i],
                focused: i == focus,
                onChoose: (o) => setState(() {
                  _chosen[i] = o;
                  if (e.kind == 'hold_quench') _focus = i;
                }),
                onFocus: () => setState(() => _focus = i),
              ),
            ),
        ]);
      },
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.index, required this.e, required this.chosen, required this.focused,
      required this.onChoose, required this.onFocus});
  final int index;
  final TttExercise e;
  final int? chosen;
  final bool focused;
  final ValueChanged<int> onChoose;
  final VoidCallback onFocus;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    String micro(String combo) => combo.split('+').map(t.constituent).join(' + ');
    String opt(Object o) => switch (e.kind) {
          'hold_quench' => micro(o as String),
          'read_start' => fmtTime((o as num).toDouble()),
          _ => '${fmtNum((o as num).toDouble())} °C',
        };
    final temp = fmtNum(e.num('temperature_c') ?? 0);
    final q = switch (e.kind) {
      'hold_quench' => t.learnTttQHold(temp, fmtTime(e.num('hold_s')!)),
      'read_start' => t.learnTttQStart(temp),
      'nose' => t.learnTttQNose,
      _ => t.learnTttQMs,
    };
    String explain() {
      switch (e.kind) {
        case 'hold_quench':
          final times = e.curveTimes.entries.map((x) => '${x.key} ${fmtTime(x.value)}').join(' · ');
          final fr = e.fractions.entries.map((x) => '${t.constituent(x.key)} ${_pct(x.value)}').join(', ');
          return t.learnTttAHold(temp, times, fmtTime(e.num('hold_s')!), fr, fmtNum(e.num('ms_c') ?? 0));
        case 'read_start':
          return t.learnTttAStart(temp, fmtTime(e.num('start_s')!));
        case 'nose':
          return t.learnTttANose(fmtNum(e.num('nose_c')!), fmtTime(e.num('nose_s')!));
        default:
          return t.learnTttAMs(fmtNum(e.num('ms_c')!), fmtNum(e.num('bs_c')!), fmtNum(e.num('ae1_c')!));
      }
    }

    final cs = Theme.of(context).colorScheme;
    return SectionCard(
      key: Key('tttEx$index'),
      title: '${index + 1}. $q',
      trailing: e.kind == 'hold_quench'
          ? IconButton(
              tooltip: t.learnTttShow,
              onPressed: onFocus,
              icon: Icon(focused ? Icons.visibility : Icons.visibility_outlined),
            )
          : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, o) in e.options.indexed)
          ListTile(
            key: Key('tttEx${index}Opt$i'),
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Icon(
              chosen == null
                  ? Icons.radio_button_unchecked
                  : (i == e.answer ? Icons.check_circle : (i == chosen ? Icons.cancel : Icons.radio_button_unchecked)),
              color: chosen == null ? null : (i == e.answer ? cs.primary : (i == chosen ? cs.error : null)),
            ),
            title: Text(opt(o)),
            onTap: chosen == null ? () => onChoose(i) : null,
          ),
        if (chosen != null) ...[
          const Gap(FlSpace.s),
          Notice('${chosen == e.answer ? t.learnTttRight : t.learnTttWrong} ${explain()}',
              kind: chosen == e.answer ? 'success' : 'warning',
              icon: chosen == e.answer ? Icons.check : Icons.lightbulb_outline),
        ],
      ]),
    );
  }
}
