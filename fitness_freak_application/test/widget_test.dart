import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_freak_application/main.dart';
import 'package:fitness_freak_application/features/home_screen/home_screen.dart';
import 'package:fitness_freak_application/features/exercise_log_screen/exercise_log_screen.dart';
import 'package:fitness_freak_application/features/meal_log_screen/meal_log_screen.dart';
import 'package:fitness_freak_application/features/rest_log_screen/rest_log_screen.dart';
import 'package:fitness_freak_application/features/note_log_screen/note_log_screen.dart';
import 'package:fitness_freak_application/features/history_screen/history_screen.dart';
import 'package:fitness_freak_application/features/profile_screen/profile_screen.dart';

void main() {
  testWidgets('Page 1: LoginScreen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('FitnessFreak'), findsOneWidget);
    expect(find.text('Log in'), findsWidgets);
    expect(find.text('Sign up'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('Page 2: HomeScreen renders dashboard & bottom nav', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Calories burned'), findsOneWidget);
    expect(find.text('day streak'), findsOneWidget);
    expect(find.text('Quick add'), findsOneWidget);
    expect(find.text('Exercise'), findsOneWidget);
    expect(find.text('Meal'), findsOneWidget);
    expect(find.text('Rest'), findsOneWidget);
    expect(find.text('Note'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Page 3: ExerciseLogScreen renders all metrics', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ExerciseLogScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Add exercise'), findsOneWidget);
    expect(find.text('Run'), findsOneWidget);
    expect(find.text('Cycle'), findsOneWidget);
    expect(find.text('Lift'), findsOneWidget);
    expect(find.text('Walk'), findsOneWidget);
    expect(find.text('Swim'), findsOneWidget);
    expect(find.text('Yoga'), findsOneWidget);
    expect(find.text('Duration'), findsOneWidget);
    expect(find.text('Sets'), findsOneWidget);
    expect(find.text('Reps'), findsOneWidget);
    expect(find.text('Weight kg'), findsOneWidget);
    expect(find.text('Estimated burn'), findsOneWidget);
    expect(find.text('Save exercise'), findsOneWidget);
  });

  testWidgets('Page 4: MealLogScreen renders meal inputs', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: MealLogScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Add meal'), findsOneWidget);
    expect(find.text('Meal name'), findsOneWidget);
    expect(find.text('Paneer wrap'), findsOneWidget);
    expect(find.text('Calories'), findsOneWidget);
    expect(find.text('Breakfast'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('Dinner'), findsOneWidget);
    expect(find.text('Snack'), findsOneWidget);
    expect(find.text('Save meal'), findsOneWidget);
  });

  testWidgets('Page 5: RestLogScreen renders sleep & quality controls', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: RestLogScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Add rest'), findsOneWidget);
    expect(find.text('Sleep'), findsOneWidget);
    expect(find.text('Rest day'), findsOneWidget);
    expect(find.text('Duration'), findsOneWidget);
    expect(find.text('Quality'), findsOneWidget);
    expect(find.text('Good'), findsOneWidget);
    expect(find.text('Save rest'), findsOneWidget);
  });

  testWidgets('Page 6: NoteLogScreen renders date & note box', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: NoteLogScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Add note'), findsOneWidget);
    expect(find.text('Tue, 3 Nov 2026'), findsOneWidget);
    expect(find.text('Note'), findsOneWidget);
    expect(find.text('Save note'), findsOneWidget);
  });

  testWidgets('Page 7: HistoryScreen renders filter pills & timeline', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));
    await tester.pumpAndSettle();

    expect(find.text('History'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Exercise'), findsOneWidget);
    expect(find.text('Meals'), findsOneWidget);
    expect(find.text('TODAY · TUE 3 NOV'), findsOneWidget);
    expect(find.text('Weight training'), findsOneWidget);
    expect(find.text('Paneer wrap'), findsOneWidget);
  });

  testWidgets('Page 8: ProfileScreen renders level, streak & form', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Level'), findsOneWidget);
    expect(find.text('Streak'), findsOneWidget);
    expect(find.text('days in a row'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('Save changes'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
  });
}
