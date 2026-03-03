typedef MetricState = String;

class InputRaw {
  const InputRaw({
    this.sleepTotalMin,
    this.awakeningsCount,
    this.steps,
    this.activeMin,
    this.stressScore,
    this.fatigueScore,
    this.rhythmScore,
    this.lastSyncEpochMs,
  });

  final int? sleepTotalMin;
  final int? awakeningsCount;
  final int? steps;
  final int? activeMin;
  final int? stressScore;
  final int? fatigueScore;
  final int? rhythmScore;
  final int? lastSyncEpochMs;
}

class Baseline {
  const Baseline({
    required this.sleepTotalMin,
    required this.awakeningsCount,
    required this.steps,
    required this.activeMin,
    required this.rhythmScore,
  });

  final int sleepTotalMin;
  final int awakeningsCount;
  final int steps;
  final int activeMin;
  final int rhythmScore;
}

class Recommendation {
  const Recommendation({
    required this.category,
    required this.subtype,
    required this.reasons,
  });

  final String category;
  final String subtype;
  final List<String> reasons;
}

Recommendation getRecommendation(InputRaw raw, Baseline? baseline) {
  final List<String> reasons = <String>[];
  String category = 'FOOD';
  String subtype = 'F1_BalancedDay';

  final int sleep = raw.sleepTotalMin ?? 0;
  final int stress = raw.stressScore ?? 50;
  final int fatigue = raw.fatigueScore ?? 50;
  final int steps = raw.steps ?? 0;

  if (raw.sleepTotalMin == null) {
    reasons.add('RS_SLEEP_UNKNOWN');
  } else if (baseline != null && sleep < baseline.sleepTotalMin - 60) {
    reasons.add('RS_SLEEP_SHORT');
    category = 'SLEEP';
    subtype = 'S1_BedtimePrep';
  } else if (sleep < 360) {
    reasons.add('RS_SLEEP_SHORT');
    category = 'SLEEP';
    subtype = 'S2_FragmentedSleep';
  }

  if (stress >= 70 || fatigue >= 70) {
    reasons.add('RS_STRESS_HIGH');
    category = 'MEDITATION';
    subtype = 'M1_QuickCalm';
  }

  if (steps > 0 && steps < ((baseline?.steps ?? 6000) * 0.6)) {
    reasons.add('RS_ACTIVITY_LOW');
    if (category == 'FOOD') {
      category = 'EXERCISE';
      subtype = 'E1_IndoorWalkMorning';
    }
  }

  if (raw.lastSyncEpochMs != null) {
    final int deltaMs = DateTime.now().millisecondsSinceEpoch - raw.lastSyncEpochMs!;
    if (deltaMs > const Duration(hours: 24).inMilliseconds) {
      reasons.add('RS_DATA_STALE');
    }
  }

  return Recommendation(
    category: category,
    subtype: subtype,
    reasons: reasons,
  );
}
