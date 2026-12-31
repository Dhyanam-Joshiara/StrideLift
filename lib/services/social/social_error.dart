enum SocialProblem {
  signedOut,
  canceled,
  offline,
  busy,
  denied,
  missing,
  clash,
  setup,
  google,
  again,
  failed,
  badCode,
  ownCode,
  already,
  full,
  tooMany,
  otherAccount,
}

class SocialError implements Exception {
  const SocialError(this.problem, [this.detail = '']);

  final SocialProblem problem;
  final String detail;

  @override
  String toString() => 'SocialError(${problem.name}) $detail';
}
