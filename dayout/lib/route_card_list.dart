// route_card_list.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dayout/app_theme.dart';

/// Scrollable list of route cards shown below the filters dropdown.
/// Converted to a StatefulWidget to manage the currently expanded card index
/// and individual card favorite states.
class RouteCardList extends StatefulWidget {
  final int itemCount;
  final ValueChanged<int> onRouteTap;
  final List<String> tags;

  const RouteCardList({
    super.key,
    required this.onRouteTap,
    this.itemCount = 20,
    this.tags = const ['4hrs', '\$40', 'walking', '1-4 people'],
  });

  @override
  State<RouteCardList> createState() => _RouteCardListState();
}

class _RouteCardListState extends State<RouteCardList> {
  // Tracks which card index is currently expanded. Null means no card is expanded.
  int? _expandedIndex;

  // Explicitly initialize the Set to prevent null subtype errors
  late final Set<int> _favoriteIndices;

  @override
  void initState() {
    super.initState();
    _favoriteIndices = <int>{};
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      itemCount: widget.itemCount,
      itemBuilder: (context, index) {
        final bool useBlueAccent = index.isEven;
        final Color accentTop =
            useBlueAccent ? AppColors.blueLight : AppColors.redLight;
        final Color accentBottom =
            useBlueAccent ? AppColors.blueDark : AppColors.red;
        final Color iconColor = useBlueAccent ? AppColors.blue : AppColors.red;

        final bool isExpanded = _expandedIndex == index;
        final bool isFavorite = _favoriteIndices.contains(index);

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.ink.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                // Trigger external callback if provided
                widget.onRouteTap(index);

                // Toggle expansion: collapse if already expanded, expand this one otherwise
                setState(() {
                  _expandedIndex = isExpanded ? null : index;
                });
              },
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: 5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [accentTop, accentBottom],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 5,
                    right: 0,
                    top: 0,
                    child: IgnorePointer(
                      child: Container(
                        height: 18,
                        decoration: const BoxDecoration(
                          gradient: AppColors.glossHighlight,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.place, size: 28, color: iconColor),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cool Route ${index + 1}',
                                    style: GoogleFonts.fredoka(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.ink,
                                      letterSpacing: 0.1,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Name of Awesome Person Who Posted This',
                                    style: GoogleFonts.openSans(
                                      fontSize: 14,
                                      color: AppColors.inkSoft,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Star favorite button (always visible)
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: Icon(
                                isFavorite ? Icons.star : Icons.star_border,
                                color: isFavorite ? Colors.amber : AppColors.inkSoft,
                                size: 24,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isFavorite) {
                                    _favoriteIndices.remove(index);
                                  } else {
                                    _favoriteIndices.add(index);
                                  }
                                });

                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      _favoriteIndices.contains(index)
                                          ? 'Added to favorites'
                                          : 'Removed from favorites',
                                    ),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              isExpanded
                                  ? Icons.expand_less
                                  : Icons.chevron_right,
                              color: AppColors.inkSoft,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: widget.tags.asMap().entries.map((entry) {
                            final bool blueChip = entry.key.isEven;
                            return Chip(
                              label: Text(
                                entry.value,
                                style: GoogleFonts.openSans(
                                  fontSize: 12,
                                  color: blueChip
                                      ? AppColors.blueDark
                                      : AppColors.redDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              backgroundColor: blueChip
                                  ? AppColors.blueTint
                                  : AppColors.redTint,
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              side: BorderSide.none,
                            );
                          }).toList(),
                        ),
                        // Collapsible description container
                        if (isExpanded) ...[
                          const SizedBox(height: 12),
                          Divider(
                            height: 1,
                            color: AppColors.ink.withValues(alpha: 0.1),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Starting at Tadaima I got a katsu sandwich and hojicha latte then walked over to the park and ate infront of the california academy of sceinces before heading inside (\$3 with EBT). After walking around there for a while I took a stroll to the bison paddocks to sit and vibe.',
                            style: GoogleFonts.openSans(
                              fontSize: 13,
                              color: AppColors.ink,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}