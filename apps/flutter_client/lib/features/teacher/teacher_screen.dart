import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/l10n.dart';
import '../../app/providers.dart';
import '../../core/design_system/tokens.dart';
import '../../shared/models/activity_code.dart';
import '../../shared/widgets/widgets.dart';

export '../../shared/models/activity_code.dart';

class TeacherScreen extends ConsumerStatefulWidget {
  const TeacherScreen({super.key});
  @override
  ConsumerState<TeacherScreen> createState() => _TeacherScreenState();
}

class _TeacherScreenState extends ConsumerState<TeacherScreen> {
  final _code = TextEditingController();
  String? _created, _err;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final sim = ref.watch(simulationProvider);
    return Scaffold(
      appBar: AppBar(title: Text(t.teacherTitle)),
      body: PageBody(maxWidth: 720, children: [
        Notice(t.teacherIntro, kind: 'info', icon: Icons.co_present_outlined),
        const Gap(FlSpace.l),
        SectionCard(
          title: t.teacherCreate,
          icon: Icons.qr_code_2,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (!sim.configured) Text(t.teacherNoConfig)
            else ...[
              Text('${sim.materialId} · ${treatmentName(ref, sim.treatmentId!)} · ${fmtNum(sim.temperatureC)} °C · ${fmtNum(sim.holdMin)} min'),
              const Gap(FlSpace.m),
              FilledButton(
                onPressed: () => setState(() => _created = ActivityCode.encode(sim.input!)),
                child: Text(t.teacherCreate),
              ),
            ],
            if (_created != null) ...[
              const Gap(FlSpace.m),
              Text(t.teacherCode, style: context.text.bodySmall),
              Row(children: [
                Expanded(child: SelectableText(_created!, style: context.text.headlineSmall)),
                IconButton(onPressed: () => Clipboard.setData(ClipboardData(text: _created!)), icon: const Icon(Icons.copy)),
              ]),
            ],
          ]),
        ),
        const Gap(FlSpace.m),
        SectionCard(
          title: t.teacherEnter,
          icon: Icons.input,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextField(controller: _code, decoration: InputDecoration(hintText: 'FL-…', errorText: _err)),
            const Gap(FlSpace.m),
            FilledButton(
              onPressed: () {
                final cfg = ActivityCode.decode(_code.text);
                if (cfg == null) {
                  setState(() => _err = t.teacherInvalid);
                  return;
                }
                ref.read(simulationProvider.notifier).loadConfig(cfg);
                context.push('/lab/params');
              },
              child: Text(t.teacherLoad),
            ),
          ]),
        ),
      ]),
    );
  }
}
