part of 'fit_state.dart';

enum HomeExtraKind { raceDay, reminders, recovery, evening, update, backup, cycle, photo, guides, missions, race, challenge }

class HomeExtra {
  const HomeExtra(this.kind);

  final HomeExtraKind kind;

  @override
  bool operator ==(Object other) => other is HomeExtra && other.kind == kind;

  @override
  int get hashCode => kind.hashCode;
}

mixin HomeExtraState on MotivationState, TimelineState, RunState, SorenessAskState, EveningState, PlayState {
  static const photoFirstDays = 3;

  bool get nudgeAskWaiting {
    if (nudgeAsked || nudgesOn || !onboarded) return false;
    if (sessions.isNotEmpty) return true;
    final since = profile.since;
    return since != null && daysBetween(dayOf(since), todayDate()) >= 2;
  }

  bool get _challengeOpen {
    if (!gamification || challengeCardHidden || missionCardDue) return false;
    final plan = currentPlan;
    return (plan != null && goalsDone(plan) < plan.goals.length) || runningChallenges.any((c) => !ownReached(c));
  }

  HomeExtra? homeExtra(DateTime now, {bool update = false, bool backup = false, bool hint = false, bool guides = false}) {
    if (!onboarded) return null;
    final race = raceCard;
    if (race != null && race.date == dayOf(now)) return const HomeExtra(HomeExtraKind.raceDay);
    if (nudgeAskWaiting) return HomeExtra(eveningDue(now) ? HomeExtraKind.evening : HomeExtraKind.reminders);
    final photo = daysUntilPhoto;
    final photoNew = photo != null && photo <= 0 && photo > -photoFirstDays;
    final kind = soreAskAt(now) != null
        ? HomeExtraKind.recovery
        : eveningDue(now)
        ? HomeExtraKind.evening
        : update
        ? HomeExtraKind.update
        : backup && !hint
        ? HomeExtraKind.backup
        : cycleOfferDue && !hint
        ? HomeExtraKind.cycle
        : photoNew
        ? HomeExtraKind.photo
        : guides
        ? HomeExtraKind.guides
        : missionCardDue
        ? HomeExtraKind.missions
        : photoDue
        ? HomeExtraKind.photo
        : race != null && !RunTracker.instance.active
        ? HomeExtraKind.race
        : _challengeOpen && !hint
        ? HomeExtraKind.challenge
        : null;
    return kind == null ? null : HomeExtra(kind);
  }
}
