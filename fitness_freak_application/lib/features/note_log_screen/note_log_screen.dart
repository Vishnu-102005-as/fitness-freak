import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';

class NoteLogScreen extends StatefulWidget {
  const NoteLogScreen({super.key});

  @override
  State<NoteLogScreen> createState() => _NoteLogScreenState();
}

class _NoteLogScreenState extends State<NoteLogScreen> {
  late final TextEditingController _noteController;
  DateTime _selectedDate = DateTime(2026, 11, 3);
  String _dateFormatted = 'Tue, 3 Nov 2026';

  static const List<String> _weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: 'Squats felt strong today. Add 2.5 kg\nnext week.',
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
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
      final weekday = _weekdays[picked.weekday - 1];
      final month = _months[picked.month - 1];
      setState(() {
        _selectedDate = picked;
        _dateFormatted = '$weekday, ${picked.day} $month ${picked.year}';
      });
    }
  }

  void _saveNote() {
    final text = _noteController.text.replaceAll('\n', ' ').trim();
    AppState.instance.addNote(
      noteText: text.isEmpty
          ? 'Squats felt strong today. Add 2.5 kg next week.'
          : text,
      dateFormatted: _dateFormatted,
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
                'Note saved to your history!',
                style: TextStyle(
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
                            _CloseButton(
                              onTap: () => Navigator.maybePop(context),
                            ),
                            const SizedBox(width: 16),
                            const Text(
                              'Add note',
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

                        // Date row card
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
                                Icons.calendar_today_outlined,
                                color: Color(0xFF949894),
                                size: 20,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  _dateFormatted,
                                  style: const TextStyle(
                                    fontFamily: 'Sora',
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _pickDate,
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
                            .fadeIn(delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.08, end: 0, delay: 100.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 24),

                        // Note label
                        const Text(
                          'Note',
                          style: TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 160.ms, duration: 300.ms),

                        const SizedBox(height: 10),

                        // Multi-line Note Area with Green Border
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            constraints: const BoxConstraints(minHeight: 280),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF131613),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: apc.primary(),
                                width: 1.4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: apc.primary().withValues(alpha: 0.08),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _noteController,
                              maxLines: null,
                              expands: true,
                              textAlignVertical: TextAlignVertical.top,
                              style: const TextStyle(
                                fontFamily: 'Sora',
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Write your workout or health notes...',
                                hintStyle: TextStyle(
                                  fontFamily: 'Sora',
                                  color: Colors.white38,
                                  fontSize: 17,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .scaleXY(begin: 0.97, end: 1, delay: 220.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                        const SizedBox(height: 24),

                        // Save note Button
                        _SaveNoteButton(
                          onTap: _saveNote,
                        )
                            .animate()
                            .fadeIn(delay: 320.ms, duration: 400.ms, curve: Curves.easeOutCubic)
                            .slideY(begin: 0.15, end: 0, delay: 320.ms, duration: 400.ms, curve: Curves.easeOutCubic),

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

class _SaveNoteButton extends StatefulWidget {
  final VoidCallback onTap;

  const _SaveNoteButton({required this.onTap});

  @override
  State<_SaveNoteButton> createState() => _SaveNoteButtonState();
}

class _SaveNoteButtonState extends State<_SaveNoteButton> {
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
              'Save note',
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

