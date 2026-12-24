import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/run_rival.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'beat_line.dart' show standIcon, startsBig;
import 'glass.dart';
import 'route_view.dart' show routeClock;
import 'run_plan_parts.dart' show runLength;
import 'ui_kit.dart';

const _yard = 0.9144;

String rivalDay(RunRival r, [AppLocalizations? words]) {
  final w = words ?? t;
  if (r.best) return w.rivalBestRun;
  final ago = daysBetween(r.date, todayDate());
  if (ago <= 0) return w.beatToday;
  return ago < 7 && (words == null || words.localeName == t.localeName) ? t.weekdayInline(r.date.weekday) : w.rivalLastRun;
}

String rivalLine(RunRival r) => '${startsBig(r.best ? t.shortDate(r.date) : rivalDay(r))}, ${runLength(r.meters / 1000)} · ${routeClock(r.sec)}';

String rivalText(RunRival r, RivalStand s, {required bool miles}) {
  final day = rivalDay(r);
  final done = s.finishedBy;
  if (done != null) {
    final far = runLength(r.meters / 1000);
    return done == 0
        ? t.rivalDoneLevel(far, day)
        : done > 0
            ? t.rivalDoneAhead(far, routeClock(done), day)
            : t.rivalDoneBehind(far, routeClock(-done), startsBig(day));
  }
  if (s.meters == 0) return t.beatLevel(day);
  final n = s.meters.abs();
  final m = ltr(miles ? '${(n / _yard / 10).round() * 10} yd' : '$n m');
  return s.meters > 0 ? t.rivalAhead(m, day) : startsBig(t.rivalBehind(m, day));
}

String rivalSaid(RunRival r, RivalStand s, AppLocalizations w, {required bool miles}) {
  final day = rivalDay(r, w);
  if (s.finishedBy != null) return '';
  if (s.meters == 0) return w.rivalSaidLevel(day);
  final n = miles ? (s.meters.abs() / _yard / 10).round() * 10 : s.meters.abs();
  if (s.meters > 0) return miles ? w.rivalSaidAheadYd(n, day) : w.rivalSaidAhead(n, day);
  return startsBig(miles ? w.rivalSaidBehindYd(n, day) : w.rivalSaidBehind(n, day));
}

class RivalBar extends StatelessWidget {
  const RivalBar(this.run, {super.key});

  final RunTracker run;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final race = run.race, stand = run.rivalStand;
    if (race == null || stand == null) return const SizedBox.shrink();
    final r = race.rival;
    final waits = run.rivalWaits;
    final ahead = stand.sign > 0;
    final text = waits ? t.rivalWait : rivalText(r, stand, miles: fit.isMiFor(run.activity.exerciseId));
    double at(double m) => (m / r.meters).clamp(0.0, 1.0);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Icon(waits ? PhosphorIconsRegular.gps : standIcon(stand.sign),
            size: 14, color: !waits && ahead ? gc.sage : gc.textSecondary),
        const SizedBox(width: 7),
        Expanded(
            child: Text(text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(15, weight: FontWeight.w700, color: waits ? gc.textSecondary : gc.text, height: 1.25))),
      ]),
      const SizedBox(height: 8),
      ExcludeSemantics(
        child: SizedBox(
          height: 14,
          child: LayoutBuilder(builder: (context, box) {
            final w = box.maxWidth;
            Widget line(double to, Color c) => PositionedDirectional(
                start: 0, top: 4, child: Container(width: w * to, height: 6, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(3))));
            return Stack(clipBehavior: Clip.none, children: [
              line(1, gc.bgRaised),
              line(at(stand.mine), waits ? gc.textTertiary : gc.accent),
              PositionedDirectional(
                start: (w * at(stand.theirs) - 2).clamp(0.0, w - 4),
                top: 0,
                child: Container(width: 4, height: 14, decoration: BoxDecoration(color: gc.text, borderRadius: BorderRadius.circular(2))),
              ),
            ]);
          }),
        ),
      ),
    ]);
  }
}

Future<void> showRivalSheet(BuildContext context, String activityId) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) {
        final all = fit.rivalsFor(activityId);
        void pick(String v) {
          Navigator.pop(sheet);
          fit.pickRival(v);
        }

        return AppSheet(children: [
          SheetTitle(t.rivalTitle),
          const SizedBox(height: 14),
          OptionGroup([
            if (all != null)
              OptionItem(t.rivalLast,
                  icon: PhosphorIconsRegular.clockCounterClockwise,
                  detail: rivalLine(all.last),
                  selected: fit.rivalPick == 'last' || fit.rivalPick == 'best' && all.best == null,
                  onTap: () => pick('last')),
            if (all?.best case final best?)
              OptionItem(t.rivalBest,
                  icon: PhosphorIconsRegular.medal, detail: rivalLine(best), selected: fit.rivalPick == 'best', onTap: () => pick('best')),
            OptionItem(t.rivalNone,
                icon: PhosphorIconsRegular.personSimpleRun, detail: t.rivalNoneHint, selected: fit.rivalPick == 'off', onTap: () => pick('off')),
          ]),
        ]);
      },
    );
