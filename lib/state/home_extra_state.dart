part of 'fit_state.dart';

enum HomeExtraKind { raceDay, recovery, evening, level, photo, missions, race }

class HomeExtra {
  const HomeExtra(this.kind);

  final HomeExtraKind kind;

  @override
  bool operator ==(Object other) => other is HomeExtra && other.kind == kind;

  @override
  int get hashCode => kind.hashCode;
}

mixin HomeExtraState on MotivationState, TimelineState, RunState, SorenessAskState, EveningState {
  static const photoFirstDays = 3;

  bool get nudgeAskWaiting {
    if (nudgeAsked || nudgesOn || !onboarded) return false;
    if (sessions.isNotEmpty) return true;
    final since = profile.since;
    return since != null && daysBetween(dayOf(since), todayDate()) >= 2;
  }

  bool levelWaiting(DateTime now) => false;

  bool missionsWaiting(DateTime now) => false;

  HomeExtra? homeExtra(DateTime now) {
    if (!onboarded) return null;
    final race = raceCard;
    if (race != null && race.date == dayOf(now)) return const HomeExtra(HomeExtraKind.raceDay);
    if (nudgeAskWaiting) return null;
    final photo = daysUntilPhoto;
    final photoNew = photo != null && photo <= 0 && photo > -photoFirstDays;
    final kind = soreAskAt(now) != null
        ? HomeExtraKind.recovery
        : eveningDue(now)
        ? HomeExtraKind.evening
        : levelWaiting(now)
        ? HomeExtraKind.level
        : photoNew
        ? HomeExtraKind.photo
        : missionsWaiting(now)
        ? HomeExtraKind.missions
        : photoDue
        ? HomeExtraKind.photo
        : race != null && !RunTracker.instance.active
        ? HomeExtraKind.race
        : null;
    return kind == null ? null : HomeExtra(kind);
  }

  HomeExtra? get homeExtraNow => homeExtra(soreClock());
}
