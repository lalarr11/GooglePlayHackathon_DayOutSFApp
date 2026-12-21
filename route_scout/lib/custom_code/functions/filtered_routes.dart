import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

List<RoutesRecord> filteredRoutes(
  List<RoutesRecord> routes,
  String filterBudget,
  String filterDuration,
  String filterGroupSize,
  String filterTime,
  String filterTransport,
) {
  final all = routes;
  return all.where((r) {
    final groupMatch = r.groupSizeCategory == filterGroupSize;
    final budgetMatch = r.budgetCategory == filterBudget;
    final durationMatch = r.durationCategory == filterDuration;
    final timeMatch = r.timeCategory == filterTime;
    final transportMatch = r.transportCategory == filterTransport;
    return groupMatch &&
        budgetMatch &&
        durationMatch &&
        timeMatch &&
        transportMatch;
  }).toList();
}
