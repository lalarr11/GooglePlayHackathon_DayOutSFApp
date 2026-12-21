import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _filterGroupSize = '1-2 · Solo/Duo';
  String get filterGroupSize => _filterGroupSize;
  set filterGroupSize(String value) {
    _filterGroupSize = value;
  }

  String _filterBudget = '\$\$ · Moderate';
  String get filterBudget => _filterBudget;
  set filterBudget(String value) {
    _filterBudget = value;
  }

  String _filterDuration = '2-4 hrs';
  String get filterDuration => _filterDuration;
  set filterDuration(String value) {
    _filterDuration = value;
  }

  String _filterTime = 'Afternoon';
  String get filterTime => _filterTime;
  set filterTime(String value) {
    _filterTime = value;
  }

  String _filterTransport = 'Walking';
  String get filterTransport => _filterTransport;
  set filterTransport(String value) {
    _filterTransport = value;
  }
}
