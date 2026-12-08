import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';

class MealLogScreen extends StatefulWidget {
  const MealLogScreen({super.key});

  @override
  State<MealLogScreen> createState() => _MealLogScreenState();
}

class _MealLogScreenState extends State<MealLogScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _caloriesController;

  final List<String> _mealTimes = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];
  String _selectedMealTime = 'Lunch';
  String _timeFormatted = '1:30 PM';
  TimeOfDay _selectedTime = const TimeOfDay(hour: 13, minute: 30);

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Paneer wrap');
    _caloriesController = TextEditingController(text: '520');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: apc.primary(),
              onPrimary: Colors.black,
              surface: const Color(0xFF171917),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      final hourOfPeriod =
          picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod;
      final minuteStr = picked.minute.toString().padLeft(2, '0');
      final period = picked.period == DayPeriod.am ? 'AM' : 'PM';
      setState(() {
        _selectedTime = picked;
        _timeFormatted = '$hourOfPeriod:$minuteStr $period';
      });
    }
  }

  void _saveMeal() {
    final cal = int.tryParse(_caloriesController.text.trim()) ?? 520;
    final mealName = _nameController.text.trim().isEmpty
        ? 'Paneer wrap'
        : _nameController.text.trim();

    AppState.instance.addMeal(
      name: mealName,
      calories: cal,
      mealTime: _selectedMealTime,
      timeFormatted: _timeFormatted,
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
                '$mealName logged ($cal kcal)!',
                style: const TextStyle(
                  fontFamily: 'Sora',
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(milliseconds: 1600),
      ),
    );

    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: apc.BgColor(),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Bar: Close Button + Title
                        Row(
                          children: [
                            _CloseSquircleButton(
                              onTap: () => Navigator.maybePop(context),
                            ),
                            const SizedBox(width: 16),
                            const Text(
                              'Add meal',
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

                        const SizedBox(height: 28),

                        // Meal name section
                        const Text(
                          'Meal name',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 80.ms, duration: 300.ms),

                        const SizedBox(height: 10),

                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFF252825),
                              width: 1.2,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 4,
                          ),
                          child: TextField(
                            controller: _nameController,
                            style: const TextStyle(
                              fontFamily: 'Sora',
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Enter meal name',
                              hintStyle: TextStyle(
                                fontFamily: 'Sora',
                                color: Colors.white38,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 120.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 120.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 24),

                        // Calories section
                        const Text(
                          'Calories',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 180.ms, duration: 300.ms),

                        const SizedBox(height: 10),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 18,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF141714),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: apc.primary(),
                              width: 1.4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: apc.primary().withValues(alpha: 0.10),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _caloriesController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 44,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                              const Text(
                                'kcal',
                                style: TextStyle(
                                  fontFamily: 'Sora',
                                  color: Color(0xFF949894),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .scaleXY(begin: 0.96, end: 1, delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 24),

                        // Meal time section
                        const Text(
                          'Meal time',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 280.ms, duration: 300.ms),

                        const SizedBox(height: 12),

                        Row(
                          children: List.generate(_mealTimes.length, (index) {
                            final mealTime = _mealTimes[index];
                            final isSelected = mealTime == _selectedMealTime;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index < _mealTimes.length - 1 ? 8 : 0,
                                ),
                                child: _MealTimeChip(
                                  label: mealTime,
                                  isSelected: isSelected,
                                  onTap: () {
                                    setState(() {
                                      _selectedMealTime = mealTime;
                                    });
                                  },
                                ),
                              ),
                            );
                          }),
                        )
                            .animate()
                            .fadeIn(delay: 320.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 320.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 14),

                        // Timestamp picker row
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 18,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.access_time_rounded,
                                color: Color(0xFF949894),
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Today, $_timeFormatted',
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _pickTime,
                                behavior: HitTestBehavior.opaque,
                                child: Text(
                                  'Change',
                                  style: TextStyle(
                                    fontFamily: 'Sora',
                                    color: apc.primary(),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 380.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 380.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const Spacer(),
                        const SizedBox(height: 32),

                        // Save meal Button
                        _PrimaryGreenButton(
                          label: 'Save meal',
                          onTap: _saveMeal,
                        )
                            .animate()
                            .fadeIn(delay: 440.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.15, end: 0, delay: 440.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MealTimeChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _MealTimeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_MealTimeChip> createState() => _MealTimeChipState();
}

class _MealTimeChipState extends State<_MealTimeChip> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final activeColor = apc.primary();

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
          height: 54,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? activeColor.withValues(alpha: 0.12)
                : const Color(0xFF151715),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: widget.isSelected ? activeColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: 'Sora',
                    color: widget.isSelected ? activeColor : Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CloseSquircleButton extends StatefulWidget {
  final VoidCallback onTap;

  const _CloseSquircleButton({required this.onTap});

  @override
  State<_CloseSquircleButton> createState() => _CloseSquircleButtonState();
}

class _CloseSquircleButtonState extends State<_CloseSquircleButton> {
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

class _PrimaryGreenButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _PrimaryGreenButton({
    required this.label,
    required this.onTap,
  });

  @override
  State<_PrimaryGreenButton> createState() => _PrimaryGreenButtonState();
}

class _PrimaryGreenButtonState extends State<_PrimaryGreenButton> {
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
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                fontFamily: 'Sora',
                color: Colors.black,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

