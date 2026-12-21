// filter_helper.dart

/// How the user plans to get around on this route.
enum TransitType { walking, transit, car }

/// The vibe of the outing — changes what kind of routes make sense
/// to surface (e.g. a date probably wants fewer, more curated stops
/// than a casual hang).
enum HangoutType { casual, date }

/// Holds the values collected from the filters form.
/// This acts as a simple data-transfer object (DTO) so the UI layer
/// (RouteList) doesn't need to pass around each field separately — it
/// just builds one FilterData and hands it off.
class FilterData {
  final TransitType transitType;
  final HangoutType hangoutType;

  /// Hours the user wants to spend, in whole-hour steps.
  /// 0 = "Under 1 hr", 1-7 = that many hours, 8 = "8+ hrs".
  final int timeHours;

  /// Budget tier in $20 steps. 0 = $0, 1 = $20, ... 5 = "$100+".
  final int moneyTier;

  /// Number of people in the group, 1-15.
  final int groupSize;

  // All fields are required and final, so once a FilterData is created
  // it's immutable — you build a new one each time the form is submitted
  // rather than mutating an existing instance.
  const FilterData({
    required this.transitType,
    required this.hangoutType,
    required this.timeHours,
    required this.moneyTier,
    required this.groupSize,
  });

  /// Human-readable label for [timeHours], shared by the slider UI and
  /// anything downstream (logging, summaries) that wants to display it.
  String get timeLabel {
    if (timeHours <= 0) return 'Under 1 hr';
    if (timeHours >= 8) return '8+ hrs';
    return '$timeHours hr${timeHours == 1 ? '' : 's'}';
  }

  /// Human-readable label for [moneyTier] — $0, $20, ... up to "$100+".
  String get moneyLabel {
    if (moneyTier >= 5) return '\$100+';
    return '\$${moneyTier * 20}';
  }

  // Handy for debugging — lets you `print(data)` or log it and see
  // every field's value at a glance instead of the default Instance of...
  @override
  String toString() {
    return 'FilterData(transitType: $transitType, hangoutType: $hangoutType, '
        'time: $timeLabel, money: $moneyLabel, groupSize: $groupSize)';
  }
}

/// Entry point for whatever should happen once the user taps
/// "Apply Filters" in RouteList. Keeping this in its own file/function
/// means RouteList only needs to know "call submitFilters(data)" —
/// it doesn't need to know or care how filtering is actually implemented.
void submitFilters(FilterData data) {
  // Step 1: Receive the fully-built FilterData object from the form.
  // At this point all values have already been validated/collected
  // by RouteList's _handleSubmit(), so this function can trust
  // that `data` is complete.

  // Step 2: This is a placeholder — currently we just log the result
  // so you can see the form is wired up correctly end-to-end.
  // Replace this with real logic, e.g.:
  //   - filter a list of routes based on data.transitType/hangoutType
  //   - re-fetch results from an API using data.timeHours/moneyTier as
  //     range params, and data.groupSize to size-check venues
  //   - update a state management solution (Provider/Riverpod/Bloc) so
  //     RouteList's ListView rebuilds with filtered results
  // ignore: avoid_print
  print('Filters submitted: $data');

  // Step 3 (future): once real filtering logic exists, this function
  // would likely return the filtered data, or trigger a callback/state
  // update, rather than just printing.
}