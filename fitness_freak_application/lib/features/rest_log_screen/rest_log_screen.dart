import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';

class RestLogScreen extends StatefulWidget {
  const RestLogScreen({super.key});

  @override
  State<RestLogScreen> createState() => _RestLogScreenState();
}

class _RestLogScreenState extends State<RestLogScreen> {
  bool _isSleep = true;
  int _totalMinutes = 7 * 60 + 30; // 7h 30m default
  int _quality = 4; // 4 stars = Good default

  int get _hours => _totalMinutes ~/ 60;
  int get _minutes => _totalMinutes % 60;

  String get _qualityLabel {
    switch (_quality) {
      case 5:
        return 'Excellent';
      case 4:
        return 'Good';
      case 3:
        return 'Fair';
      case 2:
        return 'Poor';
      default:
        return 'Low';
    }
  }

  void _decrementDuration() {
    if (_totalMinutes > 30) {
      setState(() {
        _totalMinutes -= 30;
      });
    }
  }

  void _incrementDuration() {
    if (_totalMinutes < 24 * 60) {
      setState(() {
        _totalMinutes += 30;
      });
    }
  }

  void _saveRest() {
    final restType = _isSleep ? 'Sleep' : 'Rest day';
    AppState.instance.addRest(
      restType: restType,
      hours: _hours,
      minutes: _minutes,
      quality: _quality,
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
                '$restType logged (${_hours}h ${_minutes}m · $_qualityLabel)!',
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
                      horizontal: 20,
                      vertical: 16,
                    ),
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
                              'Add rest',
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

                        // Segmented Pill: Sleep vs Rest day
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
                                alignment: _isSleep
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Container(
                                  width: (wid - 40 - 10) / 2,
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
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () => setState(() => _isSleep = true),
                                      child: Center(
                                        child: AnimatedDefaultTextStyle(
                                          duration: const Duration(milliseconds: 220),
                                          style: TextStyle(
                                            fontFamily: 'Sora',
                                            fontSize: 16,
                                            fontWeight: _isSleep
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                            color: _isSleep
                                                ? Colors.black
                                                : const Color(0xFF949894),
                                          ),
                                          child: const Text('Sleep'),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () => setState(() => _isSleep = false),
                                      child: Center(
                                        child: AnimatedDefaultTextStyle(
                                          duration: const Duration(milliseconds: 220),
                                          style: TextStyle(
                                            fontFamily: 'Sora',
                                            fontSize: 16,
                                            fontWeight: !_isSleep
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                            color: !_isSleep
                                                ? Colors.black
                                                : const Color(0xFF949894),
                                          ),
                                          child: const Text('Rest day'),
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
                            .fadeIn(delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                            .scaleXY(begin: 0.96, end: 1, delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 28),

                        // Duration section
                        const Text(
                          'Duration',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 160.ms, duration: 300.ms),

                        const SizedBox(height: 10),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 22,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151715),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _StepperSquircle(
                                icon: Icons.remove,
                                onTap: _decrementDuration,
                              ),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 220),
                                transitionBuilder: (child, animation) =>
                                    SlideTransition(
                                      position: Tween<Offset>(
                                        begin: const Offset(0, 0.2),
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: FadeTransition(
                                        opacity: animation,
                                        child: child,
                                      ),
                                    ),
                                child: RichText(
                                  key: ValueKey(_totalMinutes),
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '$_hours',
                                        style: const TextStyle(
                                          fontFamily: 'Sora',
                                          color: Colors.white,
                                          fontSize: 44,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: -1,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ' h  ',
                                        style: TextStyle(
                                          fontFamily: 'Sora',
                                          color: Color(0xFF949894),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      TextSpan(
                                        text: _minutes.toString().padLeft(2, '0'),
                                        style: const TextStyle(
                                          fontFamily: 'Sora',
                                          color: Colors.white,
                                          fontSize: 44,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: -1,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ' m',
                                        style: TextStyle(
                                          fontFamily: 'Sora',
                                          color: Color(0xFF949894),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              _StepperSquircle(
                                icon: Icons.add,
                                onTap: _incrementDuration,
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 200.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 28),

                        // Quality header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Quality',
                              style: TextStyle(
                                fontFamily: 'Sora',
                                color: Color(0xFF949894),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: Text(
                                _qualityLabel,
                                key: ValueKey(_qualityLabel),
                                style: TextStyle(
                                  fontFamily: 'Sora',
                                  color: apc.primary(),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 260.ms, duration: 300.ms),

                        const SizedBox(height: 12),

                        // 5 Star Rating Cards
                        Row(
                          children: List.generate(5, (index) {
                            final starNumber = index + 1;
                            final isFilled = starNumber <= _quality;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index < 4 ? 10 : 0,
                                ),
                                child: _StarCard(
                                  isFilled: isFilled,
                                  onTap: () {
                                    setState(() {
                                      _quality = starNumber;
                                    });
                                  },
                                ),
                              ),
                            );
                          }),
                        )
                            .animate()
                            .fadeIn(delay: 300.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 300.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const Spacer(),
                        const SizedBox(height: 32),

                        // Save rest Button
                        _SaveRestButton(
                          onTap: _saveRest,
                        )
                            .animate()
                            .fadeIn(delay: 380.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.15, end: 0, delay: 380.ms, duration: 400.ms, curve: Curves.easeOutCubic),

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

class _StarCard extends StatefulWidget {
  final bool isFilled;
  final VoidCallback onTap;

  const _StarCard({
    required this.isFilled,
    required this.onTap,
  });

  @override
  State<_StarCard> createState() => _StarCardState();
}

class _StarCardState extends State<_StarCard> {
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
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutBack,
        child: Container(
          height: 62,
          decoration: BoxDecoration(
            color: const Color(0xFF151715),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                widget.isFilled
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                key: ValueKey(widget.isFilled),
                color: widget.isFilled
                    ? apc.primary()
                    : const Color(0xFF949894),
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepperSquircle extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _StepperSquircle({
    required this.icon,
    required this.onTap,
  });

  @override
  State<_StepperSquircle> createState() => _StepperSquircleState();
}

class _StepperSquircleState extends State<_StepperSquircle> {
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
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF222522),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: Icon(
              widget.icon,
              color: Colors.white,
              size: 24,
            ),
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

class _SaveRestButton extends StatefulWidget {
  final VoidCallback onTap;

  const _SaveRestButton({required this.onTap});

  @override
  State<_SaveRestButton> createState() => _SaveRestButtonState();
}

class _SaveRestButtonState extends State<_SaveRestButton> {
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
              'Save rest',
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

