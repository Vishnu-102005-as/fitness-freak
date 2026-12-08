import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';
import '../../widgets/fitness_icons.dart';

class ExerciseLogScreen extends StatefulWidget {
  const ExerciseLogScreen({super.key});

  @override
  State<ExerciseLogScreen> createState() => _ExerciseLogScreenState();
}

class _ExerciseLogScreenState extends State<ExerciseLogScreen> {
  final List<Map<String, dynamic>> _types = [
    {'name': 'Run', 'type': 'run'},
    {'name': 'Cycle', 'type': 'cycle'},
    {'name': 'Lift', 'type': 'lift'},
    {'name': 'Walk', 'type': 'walk'},
    {'name': 'Swim', 'type': 'swim'},
    {'name': 'Yoga', 'type': 'yoga'},
  ];

  String _selectedType = 'Lift';
  int _duration = 45; // minutes
  int _sets = 4;
  int _reps = 10;
  int _weight = 40; // kg

  // Calibrated so Lift (45 min, 4 sets, 10 reps, 40 kg) yields ≈ 310 kcal as in Page 3
  int get _estimatedBurn {
    switch (_selectedType) {
      case 'Lift':
        final base = _duration * 5.2;
        final volumeFactor = (_sets * _reps * _weight) * 0.0475;
        return (base + volumeFactor).round();
      case 'Run':
        return (_duration * 9.5).round();
      case 'Cycle':
        return (_duration * 7.8).round();
      case 'Walk':
        return (_duration * 4.2).round();
      case 'Swim':
        return (_duration * 8.4).round();
      case 'Yoga':
        return (_duration * 3.8).round();
      default:
        return (_duration * 6.5).round();
    }
  }

  void _saveExercise() {
    AppState.instance.addExercise(
      type: _selectedType,
      duration: _duration,
      sets: _sets,
      reps: _reps,
      weight: _weight,
      calories: _estimatedBurn,
    );

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF1B2A1E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: apc.primary().withValues(alpha: 0.5)),
        ),
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: apc.primary()),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '$_selectedType logged: $_duration min, ≈ $_estimatedBurn kcal!',
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Sora',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(milliseconds: 1600),
      ),
    );

    Navigator.maybePop(context, {
      'type': _selectedType,
      'duration': _duration,
      'sets': _sets,
      'reps': _reps,
      'weight': _weight,
      'calories': _estimatedBurn,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: apc.BgColor(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Close Button + Title
              Row(
                children: [
                  _CloseButton(
                    onTap: () => Navigator.maybePop(context),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Add exercise',
                    style: TextStyle(
                      fontFamily: 'Sora',
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              )
                  .animate()
                  .fadeIn(duration: 350.ms, curve: Curves.easeOutCubic)
                  .slideY(begin: -0.15, end: 0, duration: 350.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 26),

              // Type section header
              const Text(
                'Type',
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: Color(0xFF949894),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ).animate().fadeIn(delay: 80.ms, duration: 300.ms),

              const SizedBox(height: 12),

              // Type grid (2 rows x 3 columns)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _types.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.22,
                ),
                itemBuilder: (context, index) {
                  final item = _types[index];
                  final isSelected = item['name'] == _selectedType;
                  return _ExerciseTypeCard(
                    name: item['name'],
                    type: item['type'],
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedType = item['name'];
                      });
                    },
                  )
                      .animate()
                      .fadeIn(
                        delay: (100 + index * 30).ms,
                        duration: 350.ms,
                        curve: Curves.easeOutCubic,
                      )
                      .scale(
                        begin: const Offset(0.9, 0.9),
                        end: const Offset(1, 1),
                        delay: (100 + index * 30).ms,
                        duration: 350.ms,
                        curve: Curves.easeOutBack,
                      );
                },
              ),

              const SizedBox(height: 18),

              // Duration Card
              _DurationCard(
                duration: _duration,
                onDecrement: () {
                  if (_duration > 5) {
                    setState(() => _duration -= 5);
                  }
                },
                onIncrement: () {
                  if (_duration < 240) {
                    setState(() => _duration += 5);
                  }
                },
              )
                  .animate()
                  .fadeIn(delay: 280.ms, duration: 380.ms, curve: Curves.easeOutCubic)
                  .slideY(begin: 0.08, end: 0, delay: 280.ms, duration: 380.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 16),

              // Sets, Reps, Weight kg Cards Row
              Row(
                children: [
                  Expanded(
                    child: _MetricCounterCard(
                      label: 'Sets',
                      value: _sets,
                      onDecrement: () {
                        if (_sets > 1) {
                          setState(() => _sets -= 1);
                        }
                      },
                      onIncrement: () {
                        if (_sets < 30) {
                          setState(() => _sets += 1);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricCounterCard(
                      label: 'Reps',
                      value: _reps,
                      onDecrement: () {
                        if (_reps > 1) {
                          setState(() => _reps -= 1);
                        }
                      },
                      onIncrement: () {
                        if (_reps < 100) {
                          setState(() => _reps += 1);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricCounterCard(
                      label: 'Weight kg',
                      value: _weight,
                      onDecrement: () {
                        if (_weight > 0) {
                          setState(() => _weight -= 5);
                        }
                      },
                      onIncrement: () {
                        if (_weight < 300) {
                          setState(() => _weight += 5);
                        }
                      },
                    ),
                  ),
                ],
              )
                  .animate()
                  .fadeIn(delay: 350.ms, duration: 380.ms, curve: Curves.easeOutCubic)
                  .slideY(begin: 0.08, end: 0, delay: 350.ms, duration: 380.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 16),

              // Estimated burn Card
              _EstimatedBurnCard(
                calories: _estimatedBurn,
              )
                  .animate()
                  .fadeIn(delay: 420.ms, duration: 380.ms, curve: Curves.easeOutCubic)
                  .scaleXY(begin: 0.96, end: 1, delay: 420.ms, duration: 380.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 26),

              // Save exercise Button
              _SaveExerciseButton(
                onTap: _saveExercise,
              )
                  .animate()
                  .fadeIn(delay: 480.ms, duration: 380.ms, curve: Curves.easeOutCubic)
                  .slideY(begin: 0.15, end: 0, delay: 480.ms, duration: 380.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _CloseButton extends StatefulWidget {
  final VoidCallback onTap;

  const _CloseButton({required this.onTap});

  @override
  State<_CloseButton> createState() => _CloseButtonState();
}

class _CloseButtonState extends State<_CloseButton> {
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
        scale: _isPressed ? 0.90 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutQuad,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF181A18),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Icon(
              Icons.close_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExerciseTypeCard extends StatefulWidget {
  final String name;
  final String type;
  final bool isSelected;
  final VoidCallback onTap;

  const _ExerciseTypeCard({
    required this.name,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_ExerciseTypeCard> createState() => _ExerciseTypeCardState();
}

class _ExerciseTypeCardState extends State<_ExerciseTypeCard> {
  bool _isPressed = false;

  Widget _buildIcon(Color color) {
    switch (widget.type) {
      case 'run':
        return PulseWaveIcon(color: color, size: 28);
      case 'cycle':
        return Icon(Icons.directions_bike_rounded, color: color, size: 26);
      case 'lift':
        return DumbbellIcon(color: color, size: 28);
      case 'walk':
        return Icon(Icons.directions_walk_rounded, color: color, size: 26);
      case 'swim':
        return SwimWaveIcon(color: color, size: 26);
      case 'yoga':
        return Icon(Icons.self_improvement_rounded, color: color, size: 26);
      default:
        return DumbbellIcon(color: color, size: 26);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = apc.primary();
    final inactiveColor = Colors.white;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutQuad,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFF132216)
                : const Color(0xFF151715),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: widget.isSelected ? activeColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 28,
                child: Center(
                  child: _buildIcon(
                    widget.isSelected ? activeColor : inactiveColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.name,
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: widget.isSelected ? activeColor : inactiveColor,
                  fontSize: 14,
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

class _DurationCard extends StatelessWidget {
  final int duration;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _DurationCard({
    required this.duration,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF151715),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Duration',
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: Color(0xFF949894),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) => SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(opacity: animation, child: child),
                    ),
                    child: Text(
                      '$duration',
                      key: ValueKey(duration),
                      style: const TextStyle(
                        fontFamily: 'Sora',
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'min',
                    style: TextStyle(
                      fontFamily: 'Sora',
                      color: Color(0xFF949894),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              _StepperButton(
                icon: Icons.remove,
                size: 48,
                onTap: onDecrement,
              ),
              const SizedBox(width: 12),
              _StepperButton(
                icon: Icons.add,
                size: 48,
                onTap: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricCounterCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _MetricCounterCard({
    required this.label,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF151715),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Sora',
              color: Color(0xFF949894),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) => SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.2),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(opacity: animation, child: child),
            ),
            child: Text(
              '$value',
              key: ValueKey(value),
              style: const TextStyle(
                fontFamily: 'Sora',
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StepperButton(
                icon: Icons.remove,
                size: 38,
                iconSize: 18,
                onTap: onDecrement,
              ),
              const SizedBox(width: 8),
              _StepperButton(
                icon: Icons.add,
                size: 38,
                iconSize: 18,
                onTap: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatefulWidget {
  final IconData icon;
  final double size;
  final double iconSize;
  final VoidCallback onTap;

  const _StepperButton({
    required this.icon,
    this.size = 44,
    this.iconSize = 22,
    required this.onTap,
  });

  @override
  State<_StepperButton> createState() => _StepperButtonState();
}

class _StepperButtonState extends State<_StepperButton> {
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
        scale: _isPressed ? 0.88 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutQuad,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: const Color(0xFF222522),
            borderRadius: BorderRadius.circular(widget.size / 2.8),
          ),
          child: Center(
            child: Icon(
              widget.icon,
              color: Colors.white,
              size: widget.iconSize,
            ),
          ),
        ),
      ),
    );
  }
}

class _EstimatedBurnCard extends StatelessWidget {
  final int calories;

  const _EstimatedBurnCard({required this.calories});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF111C13),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: apc.primary().withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Estimated burn',
            style: TextStyle(
              fontFamily: 'Sora',
              color: Color(0xFFA0A5A0),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '≈ ',
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: apc.primary(),
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, animation) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.25),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: Text(
                  '$calories',
                  key: ValueKey(calories),
                  style: TextStyle(
                    fontFamily: 'Sora',
                    color: apc.primary(),
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'kcal',
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: Color(0xFF949894),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SaveExerciseButton extends StatefulWidget {
  final VoidCallback onTap;

  const _SaveExerciseButton({required this.onTap});

  @override
  State<_SaveExerciseButton> createState() => _SaveExerciseButtonState();
}

class _SaveExerciseButtonState extends State<_SaveExerciseButton> {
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
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutQuad,
        child: Container(
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            color: apc.primary(),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: apc.primary().withValues(alpha: 0.30),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'Save exercise',
              style: TextStyle(
                fontFamily: 'Sora',
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
