// filters_dropdown.dart
import 'package:flutter/material.dart';
import 'package:dayout/filter_helper.dart';
import 'package:dayout/app_theme.dart';

/// Collapsible filters form shown at the top of RouteList.
/// Owns all of its own state (dropdown selections, sliders,
/// expanded/collapsed) and reports upward via [onSubmit] when the user
/// applies filters — it doesn't know or care what happens to the data
/// after that.
class FiltersDropdown extends StatefulWidget {
  final ValueChanged<FilterData> onSubmit;

  const FiltersDropdown({super.key, required this.onSubmit});

  @override
  State<FiltersDropdown> createState() => _FiltersDropdownState();
}

class _FiltersDropdownState extends State<FiltersDropdown> {
  final _formKey = GlobalKey<FormState>();

  bool _filtersExpanded = false;

  TransitType _transitType = TransitType.walking;
  HangoutType _hangoutType = HangoutType.casual;

  // Sliders are kept as doubles (Slider requires it) and rounded to
  // int when we build the FilterData on submit.
  double _timeHours = 1; // 0 = under 1 hr ... 8 = 8+ hrs
  double _moneyTier = 0; // 0 = $0 ... 5 = $100+
  double _groupSize = 1; // 1 - 15 people

  String get _timeLabel {
    final hours = _timeHours.round();
    if (hours <= 0) return 'Under 1 hr';
    if (hours >= 8) return '8+ hrs';
    return '$hours hr${hours == 1 ? '' : 's'}';
  }

  String get _moneyLabel {
    final tier = _moneyTier.round();
    if (tier >= 5) return '\$100+';
    return '\$${tier * 20}';
  }

  String _transitLabel(TransitType type) {
    switch (type) {
      case TransitType.walking:
        return 'Walking';
      case TransitType.transit:
        return 'Transit';
      case TransitType.car:
        return 'Car';
    }
  }

  IconData _transitIcon(TransitType type) {
    switch (type) {
      case TransitType.walking:
        return Icons.directions_walk;
      case TransitType.transit:
        return Icons.directions_bus;
      case TransitType.car:
        return Icons.directions_car;
    }
  }

  String _hangoutLabel(HangoutType type) {
    switch (type) {
      case HangoutType.casual:
        return 'Casual';
      case HangoutType.date:
        return 'Date';
    }
  }

  IconData _hangoutIcon(HangoutType type) {
    switch (type) {
      case HangoutType.casual:
        return Icons.emoji_people;
      case HangoutType.date:
        return Icons.favorite;
    }
  }

  void _handleSubmit() {
    // Validate first (no-op today since there are no FormField
    // validators yet, but ready for when there are).
    if (_formKey.currentState?.validate() ?? true) {
      final data = FilterData(
        transitType: _transitType,
        hangoutType: _hangoutType,
        timeHours: _timeHours.round(),
        moneyTier: _moneyTier.round(),
        groupSize: _groupSize.round(),
      );
      // Hand the built FilterData back up to whoever created this
      // widget (RouteList), instead of calling submitFilters directly.
      // This keeps FiltersDropdown reusable/testable on its own.
      widget.onSubmit(data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // A clean white surface with a hairline bottom border and a
      // faint drop shadow reads as a distinct "card" sitting on the
      // page, Yelp-style, without needing a heavy background tint.
      decoration: BoxDecoration(
        color: AppColors.white,
        border: const Border(
          bottom: BorderSide(color: AppColors.divider, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header row — tap to expand/collapse the form below.
          InkWell(
            onTap: () {
              setState(() {
                _filtersExpanded = !_filtersExpanded;
              });
            },
            child: Container(
              // A very light blue wash, like sky reflecting off water —
              // the header is where a hint of "aero" gets to show up
              // without overpowering the mostly-white/red layout below.
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.blueTint, AppColors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filters',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.blueDark,
                      fontSize: 15,
                    ),
                  ),
                  Icon(
                    _filtersExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.blue,
                  ),
                ],
              ),
            ),
          ),

          // Animates between an empty box (collapsed) and the full
          // form (expanded).
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Transit type + hangout type sit side by side —
                    // blue-tinted for transit, red-tinted for hangout,
                    // echoing the alternating accent used on route cards.
                    Row(
                      children: [
                        Expanded(
                          child: _FilterDropdown<TransitType>(
                            label: 'Getting there',
                            value: _transitType,
                            accent: AppColors.blue,
                            tint: AppColors.blueTint,
                            icon: _transitIcon(_transitType),
                            items: TransitType.values,
                            itemLabel: _transitLabel,
                            itemIcon: _transitIcon,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _transitType = value);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _FilterDropdown<HangoutType>(
                            label: 'Vibe',
                            value: _hangoutType,
                            accent: AppColors.red,
                            tint: AppColors.redTint,
                            icon: _hangoutIcon(_hangoutType),
                            items: HangoutType.values,
                            itemLabel: _hangoutLabel,
                            itemIcon: _hangoutIcon,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _hangoutType = value);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    _SliderLabel(text: 'Time', valueText: _timeLabel),
                    Slider(
                      value: _timeHours,
                      min: 0,
                      max: 8,
                      divisions: 8, // one stop per hour, 0 through 8
                      label: _timeLabel,
                      onChanged: (value) {
                        setState(() => _timeHours = value);
                      },
                    ),

                    _SliderLabel(text: 'Budget', valueText: _moneyLabel),
                    Slider(
                      value: _moneyTier,
                      min: 0,
                      max: 5,
                      divisions: 5, // $0, $20, $40, $60, $80, $100+
                      label: _moneyLabel,
                      onChanged: (value) {
                        setState(() => _moneyTier = value);
                      },
                    ),

                    _SliderLabel(
                      text: 'Group size',
                      valueText:
                          '${_groupSize.round()} ${_groupSize.round() == 1 ? 'person' : 'people'}',
                    ),
                    Slider(
                      value: _groupSize,
                      min: 1,
                      max: 15,
                      divisions: 14, // one stop per person, 1 through 15
                      label: _groupSize.round().toString(),
                      onChanged: (value) {
                        setState(() => _groupSize = value);
                      },
                    ),

                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: _handleSubmit,
                        child: const Text('Apply Filters'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            crossFadeState: _filtersExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}

/// Small label + current-value row shown above each slider, e.g.
/// "Time" on the left and "Under 1 hr" on the right, so the picked
/// value is always visible without needing to drag the thumb.
class _SliderLabel extends StatelessWidget {
  final String text;
  final String valueText;

  const _SliderLabel({required this.text, required this.valueText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(color: AppColors.inkSoft)),
          Text(
            valueText,
            style: const TextStyle(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

/// A rounded, tinted dropdown used for both the transit-type and
/// hangout-type pickers. Generic over the enum type so both share one
/// implementation instead of two near-duplicate widgets.
class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final Color accent;
  final Color tint;
  final IconData icon;
  final List<T> items;
  final String Function(T) itemLabel;
  final IconData Function(T) itemIcon;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.accent,
    required this.tint,
    required this.icon,
    required this.items,
    required this.itemLabel,
    required this.itemIcon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      icon: Icon(Icons.keyboard_arrow_down, color: accent),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: accent, fontSize: 12),
        filled: true,
        fillColor: tint,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),
      selectedItemBuilder: (context) {
        return items.map((item) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(itemIcon(item), size: 16, color: accent),
              const SizedBox(width: 6),
              Text(
                itemLabel(item),
                style: const TextStyle(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          );
        }).toList();
      },
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(itemIcon(item), size: 16, color: accent),
              const SizedBox(width: 8),
              Text(itemLabel(item)),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}