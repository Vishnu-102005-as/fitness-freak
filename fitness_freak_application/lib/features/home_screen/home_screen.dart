import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';
import '../../widgets/fitness_icons.dart';
import '../exercise_log_screen/exercise_log_screen.dart';
import '../history_screen/history_screen.dart';
import '../meal_log_screen/meal_log_screen.dart';
import '../note_log_screen/note_log_screen.dart';
import '../profile_screen/profile_screen.dart';
import '../rest_log_screen/rest_log_screen.dart';

class HomeScreen extends StatefulWidget {
  final int initialTabIndex;

  const HomeScreen({super.key, this.initialTabIndex = 0});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTabIndex;
  }

  Future<void> _navigateToModal(Widget screen) async {
    await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 0.08);
          const end = Offset.zero;
          final tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(tween),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  String _formatNumber(int value) {
    final str = value.toString();
    if (str.length <= 3) return str;
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return str.replaceAllMapped(reg, (Match m) => '${m[1]},');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: apc.BgColor(),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: _buildCurrentTab(),
      ),
      bottomNavigationBar: _BottomNavBar(
        currentIndex: _currentTab,
        onTap: (index) {
          setState(() {
            _currentTab = index;
          });
        },
      ),
    );
  }

  Widget _buildCurrentTab() {
    switch (_currentTab) {
      case 1:
        return const HistoryScreen(key: ValueKey('tab_history'));
      case 2:
        return const ProfileScreen(key: ValueKey('tab_profile'));
      default:
        return _buildHomeDashboard();
    }
  }

  Widget _buildHomeDashboard() {
    return ListenableBuilder(
      key: const ValueKey('tab_home'),
      listenable: AppState.instance,
      builder: (context, _) {
        final state = AppState.instance;

        return SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Date & Today Title
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Tue, 3 Nov',
                      style: TextStyle(
                        fontFamily: 'Sora',
                        color: Color(0xFF949894),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Today',
                      style: TextStyle(
                        fontFamily: 'Sora',
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 380.ms, curve: Curves.easeOutCubic)
                    .slideX(begin: -0.06, end: 0, duration: 380.ms, curve: Curves.easeOutCubic),

                const SizedBox(height: 22),

                // Calories Burned Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 24,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151715),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Calories burned',
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Color(0xFF949894),
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 280),
                              child: RichText(
                                key: ValueKey(state.caloriesBurned),
                                text: TextSpan(
                                  text: '${state.caloriesBurned}',
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1.5,
                                  ),
                                  children: const [
                                    TextSpan(
                                      text: ' kcal',
                                      style: TextStyle(
                                        fontFamily: 'Sora',
                                        color: Color(0xFF949894),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Goal ${state.calorieGoal}',
                              style: const TextStyle(
                                fontFamily: 'Sora',
                                color: Color(0xFF949894),
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0.0,
                          end: state.calorieProgress,
                        ),
                        duration: const Duration(milliseconds: 1100),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, _) {
                          final percent = (value * 100).round();
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 94,
                                height: 94,
                                child: CircularProgressIndicator(
                                  value: value,
                                  strokeWidth: 9.5,
                                  strokeCap: StrokeCap.round,
                                  backgroundColor: const Color(0xFF252825),
                                  valueColor: AlwaysStoppedAnimation(
                                    apc.primary(),
                                  ),
                                ),
                              ),
                              Text(
                                '$percent%',
                                style: const TextStyle(
                                  fontFamily: 'Sora',
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: 100.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                    .scaleXY(begin: 0.96, end: 1, delay: 100.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                const SizedBox(height: 14),

                // Streak & Level Row
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Streak Card
                      Expanded(
                        flex: 44,
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.local_fire_department_rounded,
                                size: 30,
                                color: apc.primary(),
                              )
                                  .animate()
                                  .scale(
                                    begin: const Offset(0.8, 0.8),
                                    end: const Offset(1.0, 1.0),
                                    delay: 250.ms,
                                    duration: 450.ms,
                                    curve: Curves.easeOutBack,
                                  ),
                              const SizedBox(height: 12),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                child: Text(
                                  '${state.streakDays}',
                                  key: ValueKey(state.streakDays),
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 34,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'day streak',
                                style: TextStyle(
                                  fontFamily: 'Sora',
                                  color: Color(0xFF949894),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 180.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                          .slideX(begin: -0.06, end: 0, delay: 180.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                      const SizedBox(width: 14),

                      // Level Card
                      Expanded(
                        flex: 56,
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Level',
                                style: TextStyle(
                                  fontFamily: 'Sora',
                                  color: Color(0xFF949894),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${state.level}',
                                style: const TextStyle(
                                  fontFamily: 'Sora',
                                  color: Colors.white,
                                  fontSize: 34,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TweenAnimationBuilder<double>(
                                tween: Tween<double>(
                                  begin: 0.0,
                                  end: state.xpProgress,
                                ),
                                duration: const Duration(milliseconds: 950),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, _) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: LinearProgressIndicator(
                                      value: value,
                                      minHeight: 8,
                                      backgroundColor: const Color(0xFF252825),
                                      valueColor: AlwaysStoppedAnimation(
                                        apc.primary(),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${_formatNumber(state.currentXp)} / ${_formatNumber(state.maxXp)} XP',
                                style: const TextStyle(
                                  fontFamily: 'Sora',
                                  color: Color(0xFF949894),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                          .slideX(begin: 0.06, end: 0, delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // Quick add Section
                const Text(
                  'Quick add',
                  style: TextStyle(
                    fontFamily: 'Sora',
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    letterSpacing: -0.3,
                  ),
                ).animate().fadeIn(delay: 280.ms, duration: 350.ms),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: _QuickAddCard(
                        title: 'Exercise',
                        icon: DumbbellIcon(color: apc.primary(), size: 26),
                        onTap: () => _navigateToModal(const ExerciseLogScreen()),
                      )
                          .animate()
                          .fadeIn(delay: 320.ms, duration: 350.ms)
                          .scale(
                            begin: const Offset(0.88, 0.88),
                            end: const Offset(1, 1),
                            delay: 320.ms,
                            duration: 350.ms,
                            curve: Curves.easeOutBack,
                          ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickAddCard(
                        title: 'Meal',
                        icon: MealForkKnifeIcon(color: apc.primary(), size: 24),
                        onTap: () => _navigateToModal(const MealLogScreen()),
                      )
                          .animate()
                          .fadeIn(delay: 370.ms, duration: 350.ms)
                          .scale(
                            begin: const Offset(0.88, 0.88),
                            end: const Offset(1, 1),
                            delay: 370.ms,
                            duration: 350.ms,
                            curve: Curves.easeOutBack,
                          ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickAddCard(
                        title: 'Rest',
                        icon: Icon(
                          Icons.nightlight_outlined,
                          color: apc.primary(),
                          size: 26,
                        ),
                        onTap: () => _navigateToModal(const RestLogScreen()),
                      )
                          .animate()
                          .fadeIn(delay: 420.ms, duration: 350.ms)
                          .scale(
                            begin: const Offset(0.88, 0.88),
                            end: const Offset(1, 1),
                            delay: 420.ms,
                            duration: 350.ms,
                            curve: Curves.easeOutBack,
                          ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickAddCard(
                        title: 'Note',
                        icon: NotePadIcon(color: apc.primary(), size: 24),
                        onTap: () => _navigateToModal(const NoteLogScreen()),
                      )
                          .animate()
                          .fadeIn(delay: 470.ms, duration: 350.ms)
                          .scale(
                            begin: const Offset(0.88, 0.88),
                            end: const Offset(1, 1),
                            delay: 470.ms,
                            duration: 350.ms,
                            curve: Curves.easeOutBack,
                          ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _QuickAddCard extends StatefulWidget {
  final Widget icon;
  final String title;
  final VoidCallback onTap;

  const _QuickAddCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  State<_QuickAddCard> createState() => _QuickAddCardState();
}

class _QuickAddCardState extends State<_QuickAddCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.91 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutQuad,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF151715),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 28,
                child: Center(child: widget.icon),
              ),
              const SizedBox(height: 10),
              Text(
                widget.title,
                style: const TextStyle(
                  fontFamily: 'Sora',
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0E0F0E),
        border: Border(
          top: BorderSide(
            color: Color(0xFF1F221F),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavBarItem(
                icon: Icons.home_outlined,
                label: 'Home',
                isSelected: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavBarItem(
                icon: Icons.access_time_rounded,
                label: 'History',
                isSelected: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavBarItem(
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                isSelected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? apc.primary() : const Color(0xFF949894);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Sora',
                color: color,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
