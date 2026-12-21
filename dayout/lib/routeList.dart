// routelist.dart
import 'package:flutter/material.dart';
import 'package:dayout/filter_helper.dart';
import 'package:dayout/filters_dropdown.dart';
import 'package:dayout/route_card_list.dart';

/// Combines FiltersDropdown (top) and RouteCardList (bottom) into the
/// full route list view. This file stays intentionally thin — it's
/// just wiring the two pieces together and handling the top-level
/// callbacks (filter submit, route tap). Visual styling lives in the
/// two child widgets and app_theme.dart, not here.
class RouteList extends StatelessWidget {
  /// Optional GlobalKey to reference the MapWidget's state.
  final GlobalKey? mapWidgetKey;

  const RouteList({
    super.key,
    this.mapWidgetKey,
  });

  // Forwards submitted filter data to the helper function.
  // Lives here (rather than inside FiltersDropdown) so FiltersDropdown
  // doesn't need to know about filter_helper.dart at all.
  void _handleFiltersSubmit(FilterData data) {
    submitFilters(data);
  }

  // Handles a tap on a route card.
  // Sends the list of Google Maps links directly into the MapWidget's addPinsFromLinks function.
  void _handleRouteTap(int index) {
    final List<String> routeLinks = [
      'https://www.google.com/maps/search/?api=1&query=37.7663,-122.4665',
      'https://www.google.com/maps/search/?api=1&query=37.7699,-122.4661',
      'https://www.google.com/maps/search/?api=1&query=37.7709,-122.4842',
    ];

    // Safely invoke addPinsFromLinks on the map widget's state if the key is provided
    (mapWidgetKey?.currentState as dynamic)?.addPinsFromLinks(routeLinks);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltersDropdown(onSubmit: _handleFiltersSubmit),
        Expanded(
          child: RouteCardList(
            onRouteTap: (index) => _handleRouteTap(index),
          ),
        ),
      ],
    );
  }
}