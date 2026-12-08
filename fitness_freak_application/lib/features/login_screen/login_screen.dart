import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../tokens/app_colors.dart';
import '../home_screen/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;

  void _submitAuth() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wid = MediaQuery.widthOf(context);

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
                      horizontal: 24,
                      vertical: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),

                        // Brand Header
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: apc.primary(),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.local_fire_department_outlined,
                                color: Colors.black,
                                size: 26,
                              ),
                            )
                                .animate()
                                .scale(
                                  duration: 450.ms,
                                  curve: Curves.easeOutBack,
                                )
                                .shimmer(
                                  delay: 500.ms,
                                  duration: 1100.ms,
                                  color: Colors.white24,
                                ),
                            const SizedBox(width: 14),
                            Text(
                              'FitnessFreak',
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: apc.TxtColor(),
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(duration: 380.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: -0.15, end: 0, duration: 380.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 36),

                        // Hero Headline
                        const Text(
                          'Log it in seconds.\nKeep the streak.',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Colors.white,
                            fontSize: 32,
                            height: 1.18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 120.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideX(begin: -0.06, end: 0, delay: 120.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 12),

                        // Subtitle
                        const Text(
                          'Workouts, meals, rest and notes in one tap.',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 200.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 32),

                        // Segmented Pill: Log in vs Sign up
                        Container(
                          width: double.infinity,
                          height: 58,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Stack(
                            children: [
                              AnimatedAlign(
                                duration: const Duration(milliseconds: 280),
                                curve: Curves.easeInOutCubic,
                                alignment: isLogin
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Container(
                                  width: (wid - 48 - 10) / 2,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: apc.primary(),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () =>
                                          setState(() => isLogin = true),
                                      behavior: HitTestBehavior.opaque,
                                      child: Center(
                                        child: AnimatedDefaultTextStyle(
                                          duration: const Duration(
                                            milliseconds: 220,
                                          ),
                                          style: TextStyle(
                                            fontFamily: 'Sora',
                                            fontSize: 16,
                                            color: isLogin
                                                ? Colors.black
                                                : const Color(0xFF949894),
                                            fontWeight: isLogin
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                          ),
                                          child: const Text('Log in'),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () =>
                                          setState(() => isLogin = false),
                                      behavior: HitTestBehavior.opaque,
                                      child: Center(
                                        child: AnimatedDefaultTextStyle(
                                          duration: const Duration(
                                            milliseconds: 220,
                                          ),
                                          style: TextStyle(
                                            fontFamily: 'Sora',
                                            fontSize: 16,
                                            color: !isLogin
                                                ? Colors.black
                                                : const Color(0xFF949894),
                                            fontWeight: !isLogin
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                          ),
                                          child: const Text('Sign up'),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 280.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .scaleXY(begin: 0.96, end: 1, delay: 280.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 28),

                        // Form Fields
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0.03, 0),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                          child: isLogin
                              ? const LoginBox(key: ValueKey('login'))
                              : const SignupBox(key: ValueKey('signup')),
                        )
                            .animate()
                            .fadeIn(delay: 340.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const Spacer(),
                        const SizedBox(height: 28),

                        // Primary Action Button
                        _AuthSubmitButton(
                          label: isLogin ? 'Log in' : 'Sign up',
                          onTap: _submitAuth,
                        )
                            .animate()
                            .fadeIn(delay: 420.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.15, end: 0, delay: 420.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 20),

                        // Forgot password link
                        Center(
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 220),
                            opacity: isLogin ? 1.0 : 0.0,
                            child: GestureDetector(
                              onTap: isLogin
                                  ? () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor: const Color(
                                            0xFF1B2A1E,
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          content: const Text(
                                            'Password reset link sent to your email!',
                                            style: TextStyle(
                                              fontFamily: 'Sora',
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  : null,
                              child: Text(
                                'Forgot password?',
                                style: TextStyle(
                                  fontFamily: 'Sora',
                                  color: apc.primary(),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 480.ms, duration: 350.ms),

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

class LoginBox extends StatelessWidget {
  const LoginBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Email',
          style: TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF949894),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        _AuthInputField(
          hintText: 'you@email.com',
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 20),
        Text(
          'Password',
          style: TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF949894),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        _AuthInputField(
          hintText: 'At least 8 characters',
          obscureText: true,
        ),
      ],
    );
  }
}

class SignupBox extends StatelessWidget {
  const SignupBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Name',
          style: TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF949894),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        _AuthInputField(
          hintText: 'Alex Morgan',
        ),
        SizedBox(height: 16),
        Text(
          'Email',
          style: TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF949894),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        _AuthInputField(
          hintText: 'you@email.com',
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 16),
        Text(
          'Password',
          style: TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF949894),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        _AuthInputField(
          hintText: 'At least 8 characters',
          obscureText: true,
        ),
      ],
    );
  }
}

class _AuthInputField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  final TextInputType keyboardType;

  const _AuthInputField({
    required this.hintText,
    this.obscureText = false,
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
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      child: TextField(
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: 'Sora',
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontFamily: 'Sora',
            color: Color(0xFF707570),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class _AuthSubmitButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _AuthSubmitButton({
    required this.label,
    required this.onTap,
  });

  @override
  State<_AuthSubmitButton> createState() => _AuthSubmitButtonState();
}

class _AuthSubmitButtonState extends State<_AuthSubmitButton> {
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
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                widget.label,
                key: ValueKey(widget.label),
                style: const TextStyle(
                  fontFamily: 'Sora',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
