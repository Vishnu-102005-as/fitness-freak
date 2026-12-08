import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';
import '../login_screen/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;

  @override
  void initState() {
    super.initState();
    final state = AppState.instance;
    _nameController = TextEditingController(text: state.userName);
    _weightController = TextEditingController(text: state.weightKg);
    _heightController = TextEditingController(text: state.heightCm);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    FocusScope.of(context).unfocus();
    AppState.instance.updateProfile(
      name: _nameController.text,
      weight: _weightController.text,
      height: _heightController.text,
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
            const Expanded(
              child: Text(
                'Profile changes saved!',
                style: TextStyle(
                  fontFamily: 'Sora',
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  void _logOut() {
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final state = AppState.instance;

        return Scaffold(
          backgroundColor: apc.BgColor(),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  const Text(
                    'Profile',
                    style: TextStyle(
                      fontFamily: 'Sora',
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 350.ms, curve: Curves.easeOutCubic)
                      .slideX(begin: -0.06, end: 0, duration: 350.ms, curve: Curves.easeOutCubic),

                  const SizedBox(height: 22),

                  // Level & Streak Row
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Level Card
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFF151715),
                              borderRadius: BorderRadius.circular(22),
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
                                const SizedBox(height: 8),
                                Text(
                                  '${state.level}',
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 38,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0.0,
                                    end: state.xpProgress,
                                  ),
                                  duration: const Duration(milliseconds: 900),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, val, _) {
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: val,
                                        minHeight: 8,
                                        backgroundColor: const Color(0xFF252825),
                                        valueColor: AlwaysStoppedAnimation(
                                          apc.primary(),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                            .slideX(begin: -0.06, end: 0, delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                        const SizedBox(width: 12),

                        // Streak Card
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: const Color(0xFF151715),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Streak',
                                  style: TextStyle(
                                    fontFamily: 'Sora',
                                    color: Color(0xFF949894),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.local_fire_department_rounded,
                                      color: apc.primary(),
                                      size: 28,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${state.streakDays}',
                                      style: const TextStyle(
                                        fontFamily: 'Sora',
                                        color: Colors.white,
                                        fontSize: 38,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -1,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'days in a row',
                                  style: TextStyle(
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
                            .fadeIn(delay: 140.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                            .slideX(begin: 0.06, end: 0, delay: 140.ms, duration: 350.ms, curve: Curves.easeOutCubic),
                      ],
                    ),
                  ),

                  const SizedBox(height: 26),

                  // Name input
                  const Text(
                    'Name',
                    style: TextStyle(
                      fontFamily: 'Sora',
                      color: Color(0xFF949894),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ).animate().fadeIn(delay: 180.ms, duration: 300.ms),

                  const SizedBox(height: 10),

                  _ProfileTextField(
                    controller: _nameController,
                    hintText: 'Your name',
                  )
                      .animate()
                      .fadeIn(delay: 220.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                      .slideY(begin: 0.08, end: 0, delay: 220.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                  const SizedBox(height: 20),

                  // Weight & Height Row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Weight (kg)',
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Color(0xFF949894),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _ProfileTextField(
                              controller: _weightController,
                              hintText: '72',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Height (cm)',
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Color(0xFF949894),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _ProfileTextField(
                              controller: _heightController,
                              hintText: '178',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 280.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                      .slideY(begin: 0.08, end: 0, delay: 280.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                  const SizedBox(height: 28),

                  // Save changes button
                  _SaveChangesButton(
                    onTap: _saveChanges,
                  )
                      .animate()
                      .fadeIn(delay: 340.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                      .slideY(begin: 0.1, end: 0, delay: 340.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                  const SizedBox(height: 26),

                  // Log out button
                  Center(
                    child: GestureDetector(
                      onTap: _logOut,
                      behavior: HitTestBehavior.opaque,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        child: Text(
                          'Log out',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 400.ms, duration: 350.ms),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;

  const _ProfileTextField({
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF151715),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF252825),
          width: 1.2,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: 'Sora',
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontFamily: 'Sora',
            color: Colors.white38,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class _SaveChangesButton extends StatefulWidget {
  final VoidCallback onTap;

  const _SaveChangesButton({required this.onTap});

  @override
  State<_SaveChangesButton> createState() => _SaveChangesButtonState();
}

class _SaveChangesButtonState extends State<_SaveChangesButton> {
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
          child: const Center(
            child: Text(
              'Save changes',
              style: TextStyle(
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

