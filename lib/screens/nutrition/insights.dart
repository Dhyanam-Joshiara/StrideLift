part of '../nutrition_screen.dart';

({IconData icon, String title, String body, String next}) insightText(Insight i) {
  String name() {
    final ex = fit.exerciseById(i.exerciseId);
    return ex == null ? i.exerciseId : exerciseName(ex);
  }

  final v = i.values;
  return switch (i.kind) {
    InsightKind.best => (
        icon: PhosphorIconsRegular.trophy,
        title: t.insBestTitle(name()),
        body: t.insBestBody(fit.weightLabel(i.weight), fit.weightLabel(i.before)),
        next: t.insBestNext,
      ),
    InsightKind.trainingFood => (
        icon: PhosphorIconsRegular.barbell,
        title: t.insTrainTitle,
        body: t.insTrainBody(_energy(v[0]), _energy(v[1])),
        next: t.insTrainNext,
      ),
    InsightKind.protein => (
        icon: PhosphorIconsRegular.egg,
        title: t.insProteinTitle,
        body: t.insProteinBody(v[0], v[1], v[2]),
        next: switch (fit.energyPlan?.style ?? EatStyle.anything) {
          EatStyle.vegetarian => t.insFoodVegetarian,
          EatStyle.eggs => t.insFoodEggs,
          EatStyle.vegan => t.insFoodVegan,
          EatStyle.jain => t.insFoodJain,
          EatStyle.anything => t.insFoodAnything,
        },
      ),
    InsightKind.stalled => (
        icon: PhosphorIconsRegular.equals,
        title: t.insStallTitle(name()),
        body: t.insStallBody(v[0], fit.weightLabel(i.weight)),
        next: t.insStallNext,
      ),
    InsightKind.volume => (
        icon: PhosphorIconsRegular.chartBar,
        title: t.insVolumeTitle,
        body: t.insVolumeBody(v.join(', ')),
        next: t.insVolumeNext,
      ),
    InsightKind.weekend => (
        icon: PhosphorIconsRegular.calendarBlank,
        title: t.insWeekendTitle,
        body: t.insWeekendBody(_energy(v[0]), _energy(v[1])),
        next: t.insWeekendNext,
      ),
    InsightKind.logging => (
        icon: PhosphorIconsRegular.notePencil,
        title: t.insLogTitle,
        body: t.insLogBody(v[0]),
        next: t.insLogNext,
      ),
  };
}

class InsightCard extends StatelessWidget {
  const InsightCard(this.all, {super.key, this.training = false});

  final List<Insight> all;
  final bool training;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final first = insightText(all.first);
    return Semantics(
      button: true,
      label: '${t.insTitle}. ${first.title}. ${first.body}',
      excludeSemantics: true,
      onTap: () => showInsightsSheet(context, training: training),
      child: Pressable(
        scale: 0.98,
        onTap: () => showInsightsSheet(context, training: training),
        child: SoftCard(
          radius: 20,
          borderColor: Colors.transparent,
          padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
          child: Row(children: [
            Icon(first.icon, size: 22, color: gc.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(first.title,
                    maxLines: lookBig(context) ? 3 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 3),
                Text(first.body,
                    maxLines: lookBig(context) ? 3 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 8),
            if (all.length > 1)
              Text('${all.length}', style: AppTheme.f(12, weight: FontWeight.w800, color: gc.textTertiary)),
            const SizedBox(width: 6),
            Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

Future<void> showInsightsSheet(BuildContext context, {bool training = false}) => _sheet<void>(context, (context) {
      final gc = context.gc;
      final all = fit.insightsAbout(training: training);
      return _sheetFrame(context, [
        SheetTitle(t.insTitle),
        const SizedBox(height: 14),
        if (all.isEmpty)
          Text(t.insEmpty, style: AppTheme.s(13, color: gc.textSecondary))
        else
          for (final i in all)
            Builder(builder: (context) {
              final x = insightText(i);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SoftCard(
                  radius: 20,
                  borderColor: Colors.transparent,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(x.icon, size: 18, color: gc.accent),
                      const SizedBox(width: 10),
                      Expanded(child: Text(x.title, style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text))),
                    ]),
                    const SizedBox(height: 8),
                    Text(x.body, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.4)),
                    const SizedBox(height: 4),
                    Text(x.next, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text, height: 1.4)),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 44),
                        child: LinkButton(t.insDismiss, color: gc.textSecondary, onTap: () {
                          HapticFeedback.selectionClick();
                          fit.dismissInsight(i.key);
                          showNotchToast(context, t.insHidden,
                              icon: PhosphorIconsRegular.eyeSlash,
                              accent: gc.textSecondary,
                              action: t.undo,
                              onTap: () => fit.restoreInsight(i.key));
                        }),
                      ),
                    ),
                  ]),
                ),
              );
            }),
      ]);
    });
