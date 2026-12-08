import 'package:flutter/foundation.dart';
import '../models/log_entry.dart';

class AppState extends ChangeNotifier {
  static final AppState instance = AppState._internal();
  AppState._internal();

  int caloriesBurned = 420;
  int calorieGoal = 600;
  int streakDays = 12;
  int level = 7;
  int currentXp = 1240;
  int maxXp = 1500;

  String userName = 'Alex Morgan';
  String weightKg = '72';
  String heightCm = '178';

  final List<LogEntry> _entries = [
    const LogEntry(
      id: '1',
      category: LogCategory.exercise,
      title: 'Weight training',
      subtitle: '45 min · 4 × 10 · 40 kg',
      trailingValue: '310',
      trailingUnit: 'kcal',
      dateGroup: 'TODAY · TUE 3 NOV',
      iconType: 'lift',
      calories: 310,
    ),
    const LogEntry(
      id: '2',
      category: LogCategory.meal,
      title: 'Paneer wrap',
      subtitle: 'Lunch · 1:30 PM',
      trailingValue: '520',
      trailingUnit: 'kcal',
      dateGroup: 'TODAY · TUE 3 NOV',
      iconType: 'meal',
      calories: 520,
    ),
    const LogEntry(
      id: '3',
      category: LogCategory.rest,
      title: 'Sleep',
      subtitle: 'Quality 4 / 5',
      trailingValue: '7h 30m',
      dateGroup: 'TODAY · TUE 3 NOV',
      iconType: 'rest',
    ),
    const LogEntry(
      id: '4',
      category: LogCategory.exercise,
      title: 'Cycle',
      subtitle: '30 min · 6:40 PM',
      trailingValue: '240',
      trailingUnit: 'kcal',
      dateGroup: 'YESTERDAY · MON 2 NOV',
      iconType: 'cycle',
      calories: 240,
    ),
    const LogEntry(
      id: '5',
      category: LogCategory.note,
      title: 'Note',
      subtitle: 'Squats felt strong today.',
      dateGroup: 'YESTERDAY · MON 2 NOV',
      iconType: 'note',
    ),
  ];

  List<LogEntry> get entries => List.unmodifiable(_entries);

  double get calorieProgress =>
      (caloriesBurned / calorieGoal).clamp(0.0, 1.0);

  int get caloriePercentage =>
      ((caloriesBurned / calorieGoal) * 100).round();

  double get xpProgress => (currentXp / maxXp).clamp(0.0, 1.0);

  void addExercise({
    required String type,
    required int duration,
    required int sets,
    required int reps,
    required int weight,
    required int calories,
  }) {
    final String displayTitle =
        type == 'Lift' ? 'Weight training' : type;
    final String subtitle = type == 'Lift'
        ? '$duration min · $sets × $reps · $weight kg'
        : '$duration min · Just now';

    _entries.insert(
      0,
      LogEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: LogCategory.exercise,
        title: displayTitle,
        subtitle: subtitle,
        trailingValue: '$calories',
        trailingUnit: 'kcal',
        dateGroup: 'TODAY · TUE 3 NOV',
        iconType: type.toLowerCase(),
        calories: calories,
      ),
    );

    caloriesBurned += calories;
    _gainXp(50);
    notifyListeners();
  }

  void addMeal({
    required String name,
    required int calories,
    required String mealTime,
    required String timeFormatted,
  }) {
    _entries.insert(
      0,
      LogEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: LogCategory.meal,
        title: name.trim().isEmpty ? 'Meal' : name.trim(),
        subtitle: '$mealTime · $timeFormatted',
        trailingValue: '$calories',
        trailingUnit: 'kcal',
        dateGroup: 'TODAY · TUE 3 NOV',
        iconType: 'meal',
        calories: calories,
      ),
    );

    _gainXp(30);
    notifyListeners();
  }

  void addRest({
    required String restType,
    required int hours,
    required int minutes,
    required int quality,
  }) {
    final durationStr = minutes > 0 ? '${hours}h ${minutes}m' : '${hours}h';
    _entries.insert(
      0,
      LogEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: LogCategory.rest,
        title: restType,
        subtitle: 'Quality $quality / 5',
        trailingValue: durationStr,
        dateGroup: 'TODAY · TUE 3 NOV',
        iconType: 'rest',
      ),
    );

    _gainXp(25);
    notifyListeners();
  }

  void addNote({
    required String noteText,
    required String dateFormatted,
  }) {
    _entries.insert(
      0,
      LogEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        category: LogCategory.note,
        title: 'Note',
        subtitle: noteText.trim().isEmpty ? 'Workout note logged.' : noteText.trim(),
        dateGroup: 'TODAY · TUE 3 NOV',
        iconType: 'note',
      ),
    );

    _gainXp(15);
    notifyListeners();
  }

  void updateProfile({
    required String name,
    required String weight,
    required String height,
  }) {
    if (name.trim().isNotEmpty) userName = name.trim();
    if (weight.trim().isNotEmpty) weightKg = weight.trim();
    if (height.trim().isNotEmpty) heightCm = height.trim();
    notifyListeners();
  }

  void _gainXp(int amount) {
    currentXp += amount;
    if (currentXp >= maxXp) {
      level += 1;
      currentXp -= maxXp;
    }
  }
}

