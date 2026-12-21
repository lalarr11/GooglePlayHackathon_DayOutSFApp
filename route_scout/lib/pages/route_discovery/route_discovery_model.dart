import '/backend/backend.dart';
import '/components/filter_box/filter_box_widget.dart';
import '/components/route_card/route_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import 'route_discovery_widget.dart' show RouteDiscoveryWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RouteDiscoveryModel extends FlutterFlowModel<RouteDiscoveryWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FilterBox.
  late FilterBoxModel filterBoxModel1;
  // Model for FilterBox.
  late FilterBoxModel filterBoxModel2;
  // Model for FilterBox.
  late FilterBoxModel filterBoxModel3;
  // Model for FilterBox.
  late FilterBoxModel filterBoxModel4;
  // Model for FilterBox.
  late FilterBoxModel filterBoxModel5;
  // Model for FilterBox.
  late FilterBoxModel filterBoxModel6;

  @override
  void initState(BuildContext context) {
    filterBoxModel1 = createModel(context, () => FilterBoxModel());
    filterBoxModel2 = createModel(context, () => FilterBoxModel());
    filterBoxModel3 = createModel(context, () => FilterBoxModel());
    filterBoxModel4 = createModel(context, () => FilterBoxModel());
    filterBoxModel5 = createModel(context, () => FilterBoxModel());
    filterBoxModel6 = createModel(context, () => FilterBoxModel());
  }

  @override
  void dispose() {
    filterBoxModel1.dispose();
    filterBoxModel2.dispose();
    filterBoxModel3.dispose();
    filterBoxModel4.dispose();
    filterBoxModel5.dispose();
    filterBoxModel6.dispose();
  }

  /// Action blocks.
  Future dropdown(BuildContext context) async {
    await dropdown(context);
  }
}
