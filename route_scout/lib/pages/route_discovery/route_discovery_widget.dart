import '/backend/backend.dart';
import '/components/filter_box/filter_box_widget.dart';
import '/components/route_card/route_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'route_discovery_model.dart';
export 'route_discovery_model.dart';

class RouteDiscoveryWidget extends StatefulWidget {
  const RouteDiscoveryWidget({super.key});

  static String routeName = 'RouteDiscovery';
  static String routePath = '/routeDiscovery';

  @override
  State<RouteDiscoveryWidget> createState() => _RouteDiscoveryWidgetState();
}

class _RouteDiscoveryWidgetState extends State<RouteDiscoveryWidget> {
  late RouteDiscoveryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RouteDiscoveryModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Container(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 0.0,
                height: 0.0,
              ),
              Container(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).primary,
                        borderRadius: BorderRadius.circular(0.0),
                        shape: BoxShape.rectangle,
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 48.0, 24.0, 24.0),
                        child: Container(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'App Name',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .onPrimary,
                                      fontSize: 32.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                              Opacity(
                                opacity: 0.8,
                                child: Text(
                                  'ROUTE DISCOVERY SYSTEM',
                                  style: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .onPrimary,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                        lineHeight: 1.0,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(height: 16.0)),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).tertiary,
                        shape: BoxShape.rectangle,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Container(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            safeSetState(() {
                                              _model
                                                      .filterBoxModel1
                                                      .dropdownValueController
                                                      ?.value =
                                                  valueOrDefault<String>(
                                                random_data
                                                    .randomInteger(0, 30)
                                                    .toString(),
                                                'Group Size',
                                              );
                                              _model.filterBoxModel1
                                                      .dropdownValue =
                                                  valueOrDefault<String>(
                                                random_data
                                                    .randomInteger(0, 30)
                                                    .toString(),
                                                'Group Size',
                                              );
                                            });
                                          },
                                          child: wrapWithModel(
                                            model: _model.filterBoxModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            updateOnChange: true,
                                            child: FilterBoxWidget(
                                              label: 'GROUP SIZE',
                                              value:
                                                  FFAppState().filterGroupSize,
                                              options:
                                                  '1-2 · Solo/Duo,3-6 · Small Group,7+ · Large Gathering',
                                              onSelect:
                                                  'app.set_filter_group_size(value)',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            safeSetState(() {
                                              _model
                                                      .filterBoxModel1
                                                      .dropdownValueController
                                                      ?.value =
                                                  valueOrDefault<String>(
                                                'Very Low (max \$20)Low (max \$50)Medium (max \$100)High (\$100-\$300)Very high (\$300+)',
                                                'Budget',
                                              );
                                              _model.filterBoxModel1
                                                      .dropdownValue =
                                                  valueOrDefault<String>(
                                                'Very Low (max \$20)Low (max \$50)Medium (max \$100)High (\$100-\$300)Very high (\$300+)',
                                                'Budget',
                                              );
                                            });
                                          },
                                          child: wrapWithModel(
                                            model: _model.filterBoxModel2,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: FilterBoxWidget(
                                              label: 'BUDGET',
                                              value: FFAppState().filterBudget,
                                              options:
                                                  '\$ · Budget,\$\$ · Moderate,\$\$\$ · Higher-End,\$\$\$\$ · Splurge',
                                              onSelect:
                                                  'app.set_filter_budget(value)',
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 16.0)),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            safeSetState(() {
                                              _model
                                                      .filterBoxModel1
                                                      .dropdownValueController
                                                      ?.value =
                                                  random_data
                                                      .randomInteger(0, 10)
                                                      .toString();
                                              _model.filterBoxModel1
                                                      .dropdownValue =
                                                  random_data
                                                      .randomInteger(0, 10)
                                                      .toString();
                                            });
                                          },
                                          child: wrapWithModel(
                                            model: _model.filterBoxModel3,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: FilterBoxWidget(
                                              label: 'DURATION (in hours)',
                                              value:
                                                  FFAppState().filterDuration,
                                              options:
                                                  'Under 2 hrs,2-4 hrs,Half Day+',
                                              onSelect:
                                                  'app.set_filter_duration(value)',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            currentUserLocationValue =
                                                await getCurrentUserLocation(
                                                    defaultLocation:
                                                        LatLng(0.0, 0.0));
                                            safeSetState(() {
                                              _model
                                                      .filterBoxModel1
                                                      .dropdownValueController
                                                      ?.value =
                                                  currentUserLocationValue!
                                                      .toString();
                                              _model.filterBoxModel1
                                                      .dropdownValue =
                                                  currentUserLocationValue!
                                                      .toString();
                                            });
                                          },
                                          child: wrapWithModel(
                                            model: _model.filterBoxModel4,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: FilterBoxWidget(
                                              label: 'LOCATION',
                                              value: FFAppState().filterTime,
                                              options:
                                                  'Morning,Afternoon,Evening,Nightlife',
                                              onSelect:
                                                  'app.set_filter_time(value)',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            safeSetState(() {
                                              _model
                                                      .filterBoxModel1
                                                      .dropdownValueController
                                                      ?.value =
                                                  getCurrentTimestamp
                                                      .toString();
                                              _model.filterBoxModel1
                                                      .dropdownValue =
                                                  getCurrentTimestamp
                                                      .toString();
                                            });
                                          },
                                          child: wrapWithModel(
                                            model: _model.filterBoxModel5,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: FilterBoxWidget(
                                              label: 'TIME OF DAY',
                                              value: FFAppState().filterTime,
                                              options:
                                                  'Morning,Afternoon,Evening,Nightlife',
                                              onSelect:
                                                  'app.set_filter_time(value)',
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 16.0)),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: wrapWithModel(
                                          model: _model.filterBoxModel6,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: FilterBoxWidget(
                                            label: 'TRANSPORTATION',
                                            value: FFAppState().filterTransport,
                                            options:
                                                'Walking,Public Transit,Driving,Biking/Scooter',
                                            onSelect:
                                                'app.set_filter_transport(value)',
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                    ].divide(SizedBox(width: 16.0)),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            ),
                          ),
                          Container(
                            height: 2.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .onPrimaryContainer,
                              shape: BoxShape.rectangle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        child: SingleChildScrollView(
                          primary: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(24.0),
                                child: StreamBuilder<List<RoutesRecord>>(
                                  stream: queryRoutesRecord(),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50,
                                          height: 50,
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    }
                                    List<RoutesRecord>
                                        columnPaddingRoutesRecordList =
                                        snapshot.data!;

                                    return Container(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          if (functions
                                                  .filteredRoutes(
                                                      columnPaddingRoutesRecordList
                                                          .toList(),
                                                      FFAppState().filterBudget,
                                                      FFAppState()
                                                          .filterDuration,
                                                      FFAppState()
                                                          .filterGroupSize,
                                                      FFAppState().filterTime,
                                                      FFAppState()
                                                          .filterTransport)
                                                  .length ==
                                              0)
                                            Container(
                                              child: Padding(
                                                padding: EdgeInsets.all(48.0),
                                                child: Container(
                                                  child: Container(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    child: Text(
                                                      'No routes match — try adjusting your filters.',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                                lineHeight: 1.4,
                                                              ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),

                                          // ff_lite_listview_data:${filtered_routes}
                                          if (functions
                                                  .filteredRoutes(
                                                      columnPaddingRoutesRecordList
                                                          .toList(),
                                                      FFAppState().filterBudget,
                                                      FFAppState()
                                                          .filterDuration,
                                                      FFAppState()
                                                          .filterGroupSize,
                                                      FFAppState().filterTime,
                                                      FFAppState()
                                                          .filterTransport)
                                                  .length !=
                                              0)
                                            StreamBuilder<List<RoutesRecord>>(
                                              stream: queryRoutesRecord(),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return Center(
                                                    child: SizedBox(
                                                      width: 50,
                                                      height: 50,
                                                      child:
                                                          CircularProgressIndicator(),
                                                    ),
                                                  );
                                                }
                                                List<RoutesRecord>
                                                    listViewRoutesRecordList =
                                                    snapshot.data!;

                                                return Builder(
                                                  builder: (context) {
                                                    final item =
                                                        listViewRoutesRecordList
                                                            .toList();

                                                    return ListView.builder(
                                                      padding: EdgeInsets.zero,
                                                      primary: false,
                                                      shrinkWrap: true,
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      itemCount: item.length,
                                                      itemBuilder:
                                                          (context, itemIndex) {
                                                        final itemItem =
                                                            item[itemIndex];
                                                        return RouteCardWidget(
                                                          key: Key(
                                                              'Key53_${itemIndex}_of_${item.length}'),
                                                          title: itemItem.title,
                                                          meta:
                                                              '${itemItem.durationLabel} · ${itemItem.priceTier}',
                                                          stops: itemItem
                                                              .stopsString,
                                                        );
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                        ].divide(SizedBox(height: 24.0)),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 48.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondary,
                        shape: BoxShape.rectangle,
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        child: Container(
                          child: Container(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 24.0,
                                  height: 24.0,
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
                                    borderRadius: BorderRadius.circular(9999.0),
                                    shape: BoxShape.rectangle,
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    'A',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w900,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondary,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w900,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ),
                                Text(
                                  'SYSTEM OPERATIONAL',
                                  style: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .onPrimary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                        lineHeight: 1.0,
                                      ),
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
