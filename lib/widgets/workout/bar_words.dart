import '../../l10n/l10n.dart';
import '../../models/bar_weight.dart';
import '../../state/fit_state.dart';

String kgWord(String id, double kg) => ltr('${fit.weightValueFor(id, kg)} ${fit.unitsFor(id)}');

String _shown(String id, double shown) => ltr('${fmt(shown)} ${fit.unitsFor(id)}');

bool barIsMachine(String id) => fit.barKindFor(id) == BarKind.none;

bool barOneEnd(String id) => fit.barKindFor(id) == BarKind.landmine;

String barWord(String id) {
  final kg = kgWord(id, fit.barKgOf(id));
  return barIsMachine(id) ? t.barNounMachine(kg) : t.barNoun(kg);
}

String platesWord(BarLoad load, String join) =>
    ltr([for (final p in load.parts) for (var i = 0; i < p.count; i++) fmt(p.weight)].join(join));

String? barLine(String id, double kg, {bool whole = false}) {
  if (!fit.showsBar(id)) return null;
  if (fit.countedBar(id) <= 0) return t.barLineNone;
  final load = fit.barLoad(id, kg);
  if (load == null) return t.barLineUnder(barWord(id));
  final bar = _shown(id, load.bar);
  if (!whole && fit.typesPlates(id)) {
    if (load.oneEnd) return t.barLineEndWith(bar, kgWord(id, kg));
    return load.plates <= 0
        ? t.barLineWith(barWord(id), kgWord(id, kg))
        : t.barLineWithEach(barWord(id), kgWord(id, kg), fmt(load.each));
  }
  if (load.plates <= 0) return load.oneEnd ? t.barLineEndOnly(bar) : t.barLineOnly(barWord(id));
  if (load.oneEnd) return t.barLineEnd(bar, _shown(id, load.plates));
  if ((load.loadable - load.bar - load.plates).abs() > 0.05) return t.barLineNear(barWord(id), _shown(id, load.loadable));
  final many = load.parts.fold(0, (n, p) => n + p.count) > 1;
  final each = _shown(id, load.each);
  return many ? t.barLineParts(barWord(id), each, platesWord(load, ' + ')) : t.barLinePlus(barWord(id), each);
}

String platesUnit(String id) => t.barUnitPlates(fit.unitsFor(id));

String platesTitle(String id, {String? unit}) {
  unit = (unit ?? fit.unitsFor(id)).toUpperCase();
  return barOneEnd(id) || barIsMachine(id) ? t.barRulerEnd(unit) : t.barRulerPlates(unit);
}

String? planBarLine(String id) {
  if (fit.countedBar(id) <= 0) return null;
  final plates = fit.typesPlates(id);
  if (barOneEnd(id)) {
    final bar = kgWord(id, fit.barKgOf(id));
    return plates ? t.barPlanEnd(bar) : t.barPlanEndWhole(bar);
  }
  return plates ? t.barPlanPlates(barWord(id)) : t.barPlanWhole(barWord(id));
}

bool saysBarIncluded(String id, double kg) => fit.showsPlates(id, kg);

bool barIsIn(String id, double kg) => fit.liftsBar(id) && !fit.underBar(id, kg);
