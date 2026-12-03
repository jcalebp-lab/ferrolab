import 'dart:convert';

import 'models.dart';

/// Código de actividad y de enlace compartible (FR-20): codifica SOLO la configuración; no identifica a nadie.
/// v3 conserva decimales, protocolo, baño y el temple previo de un revenido («del historial»); v2 y v1 (antiguos)
/// siguen aceptándose.
abstract final class ActivityCode {
  static const _materials = ['aisi_1045', 'aisi_8620', 'astm_a48_class_35'];
  static const _treatments = ['quench', 'temper', 'quench_temper', 'anneal', 'normalize', 'austemper', 'martemper'];
  static const _priorModes = ['reference', 'history', 'theory'];

  static String _n(double? v) => v == null ? '' : (v == v.roundToDouble() ? v.toStringAsFixed(0) : '$v');

  static String encode(SimulationInput i) {
    final raw = [
      '3',
      _materials.indexOf(i.materialId),
      _treatments.indexOf(i.treatmentId),
      _n(i.targetTemperatureC),
      _n(i.holdTimeMin),
      i.protocolId ?? '',
      _n(i.bathTemperatureC),
      _n(i.bathTimeMin),
      _priorModes.indexOf(i.priorMode).clamp(0, 2),
      i.priorProtocolId ?? '',
      _n(i.priorTemperatureC),
      _n(i.priorHoldMin),
    ].join('|');
    return 'FL-${base64Url.encode(utf8.encode(raw)).replaceAll('=', '')}';
  }

  static SimulationInput? decode(String code) {
    try {
      var b = code.trim().replaceFirst(RegExp('^FL-', caseSensitive: false), '');
      while (b.length % 4 != 0) {
        b += '=';
      }
      final p = utf8.decode(base64Url.decode(b)).split('|');
      final v3 = p.length == 12 && p[0] == '3';
      final v2 = v3 || (p.length == 9 && p[0] == '2');
      if (!(v2 || (p.length == 5 && p[0] == '1'))) return null;
      final m = int.parse(p[1]), tr = int.parse(p[2]);
      final temp = double.parse(p[3]), hold = double.parse(p[4]);
      if (m < 0 || m >= _materials.length || tr < 0 || tr >= _treatments.length) return null;
      if (temp < 20 || temp > 1600 || hold < 0 || hold > 1440) return null;
      double? opt(String s) => s.isEmpty ? null : double.parse(s);
      final idOk = RegExp(r'^[a-z0-9_]{1,80}$');
      final proto = v2 && p[5].isNotEmpty ? p[5] : null;
      if (proto != null && !idOk.hasMatch(proto)) return null;
      final priorProto = v3 && p[9].isNotEmpty ? p[9] : null;
      if (priorProto != null && !idOk.hasMatch(priorProto)) return null;
      final priorT = v3 ? opt(p[10]) : null, priorH = v3 ? opt(p[11]) : null;
      if ((priorT != null && (priorT < 20 || priorT > 1600)) || (priorH != null && (priorH < 0 || priorH > 1440))) {
        return null;
      }
      final bathT = v2 ? opt(p[6]) : null, bathS = v2 ? opt(p[7]) : null;
      if ((bathT != null && (bathT < 0 || bathT > 1600)) || (bathS != null && (bathS < 0 || bathS > 1440))) return null;
      return SimulationInput(
          materialId: _materials[m],
          treatmentId: _treatments[tr],
          targetTemperatureC: temp,
          holdTimeMin: hold,
          protocolId: proto,
          bathTemperatureC: bathT,
          bathTimeMin: bathS,
          priorMode: v2 ? _priorModes[int.parse(p[8]).clamp(0, 2)] : 'reference',
          priorProtocolId: priorProto,
          priorTemperatureC: priorT,
          priorHoldMin: priorH);
    } on Object {
      return null;
    }
  }
}
