enum LogCategory {
  exercise,
  meal,
  rest,
  note,
}

class LogEntry {
  final String id;
  final LogCategory category;
  final String title;
  final String subtitle;
  final String? trailingValue;
  final String? trailingUnit;
  final String dateGroup; // e.g., 'TODAY · TUE 3 NOV' or 'YESTERDAY · MON 2 NOV'
  final String iconType; // 'lift', 'run', 'cycle', 'walk', 'swim', 'yoga', 'meal', 'rest', 'note'
  final int? calories;

  const LogEntry({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    this.trailingValue,
    this.trailingUnit,
    required this.dateGroup,
    required this.iconType,
    this.calories,
  });
}

