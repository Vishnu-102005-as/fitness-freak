import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../models/log_entry.dart';
import '../../services/app_state.dart';
import '../../tokens/app_colors.dart';
import '../../widgets/fitness_icons.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final List<String> _filters = ['All', 'Exercise', 'Meals', 'Rest', 'Notes'];
  String _selectedFilter = 'All';

  List<LogEntry> _filteredEntries(List<LogEntry> all) {
    switch (_selectedFilter) {
      case 'Exercise':
        return all.where((e) => e.category == LogCategory.exercise).toList();
      case 'Meals':
        return all.where((e) => e.category == LogCategory.meal).toList();
      case 'Rest':
        return all.where((e) => e.category == LogCategory.rest).toList();
      case 'Notes':
        return all.where((e) => e.category == LogCategory.note).toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final entries = _filteredEntries(AppState.instance.entries);

        // Group entries by dateGroup while preserving insertion order
        final Map<String, List<LogEntry>> grouped = {};
        for (final entry in entries) {
          grouped.putIfAbsent(entry.dateGroup, () => []).add(entry);
        }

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
                    'History',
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

                  const SizedBox(height: 18),

                  // Filter Pills Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: List.generate(_filters.length, (index) {
                        final filter = _filters[index];
                        final isSelected = filter == _selectedFilter;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < _filters.length - 1 ? 10 : 0,
                          ),
                          child: _FilterPill(
                            label: filter,
                            isSelected: isSelected,
                            onTap: () {
                              setState(() {
                                _selectedFilter = filter;
                              });
                            },
                          ),
                        );
                      }),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 80.ms, duration: 350.ms, curve: Curves.easeOutCubic)
                      .slideY(begin: 0.08, end: 0, delay: 80.ms, duration: 350.ms, curve: Curves.easeOutCubic),

                  const SizedBox(height: 24),

                  // Grouped Sections
                  if (grouped.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Center(
                        child: Text(
                          'No $_selectedFilter entries yet.',
                          style: const TextStyle(
                            fontFamily: 'Sora',
                            color: Color(0xFF949894),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    )
                  else
                    ...grouped.entries.toList().asMap().entries.map((groupEntry) {
                      final groupIdx = groupEntry.key;
                      final dateHeader = groupEntry.value.key;
                      final groupItems = groupEntry.value.value;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (groupIdx > 0) const SizedBox(height: 16),
                          Text(
                            dateHeader,
                            style: const TextStyle(
                              fontFamily: 'Sora',
                              color: Color(0xFF949894),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...groupItems.asMap().entries.map((itemEntry) {
                            final itemIdx = itemEntry.key;
                            final item = itemEntry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _HistoryItemCard(
                                key: ValueKey(item.id),
                                entry: item,
                              )
                                  .animate()
                                  .fadeIn(
                                    delay: (120 + (groupIdx * 100) + (itemIdx * 50)).ms,
                                    duration: 350.ms,
                                    curve: Curves.easeOutCubic,
                                  )
                                  .slideY(
                                    begin: 0.08,
                                    end: 0,
                                    delay: (120 + (groupIdx * 100) + (itemIdx * 50)).ms,
                                    duration: 350.ms,
                                    curve: Curves.easeOutCubic,
                                  ),
                            );
                          }),
                        ],
                      );
                    }),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<_FilterPill> {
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
        scale: _isPressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? apc.primary()
                : const Color(0xFF151715),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontFamily: 'Sora',
              color: widget.isSelected ? Colors.black : Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryItemCard extends StatelessWidget {
  final LogEntry entry;

  const _HistoryItemCard({super.key, required this.entry});

  Widget _buildIcon() {
    final green = apc.primary();
    switch (entry.iconType) {
      case 'lift':
        return DumbbellIcon(color: green, size: 24);
      case 'run':
        return PulseWaveIcon(color: green, size: 24);
      case 'cycle':
        return Icon(Icons.directions_bike_rounded, color: green, size: 24);
      case 'walk':
        return Icon(Icons.directions_walk_rounded, color: green, size: 24);
      case 'swim':
        return SwimWaveIcon(color: green, size: 24);
      case 'yoga':
        return Icon(Icons.self_improvement_rounded, color: green, size: 24);
      case 'meal':
        return MealForkKnifeIcon(color: green, size: 22);
      case 'rest':
        return Icon(Icons.nightlight_outlined, color: green, size: 22);
      case 'note':
        return NotePadIcon(color: green, size: 22);
      default:
        return DumbbellIcon(color: green, size: 24);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF151715),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF1E211E),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: _buildIcon()),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  entry.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    color: Color(0xFF949894),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (entry.trailingValue != null) ...[
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  entry.trailingValue!,
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (entry.trailingUnit != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    entry.trailingUnit!,
                    style: const TextStyle(
                      fontFamily: 'Sora',
                      color: Color(0xFF949894),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

