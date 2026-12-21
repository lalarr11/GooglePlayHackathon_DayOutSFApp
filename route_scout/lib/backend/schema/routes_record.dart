import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RoutesRecord extends FirestoreRecord {
  RoutesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "durationLabel" field.
  String? _durationLabel;
  String get durationLabel => _durationLabel ?? '';
  bool hasDurationLabel() => _durationLabel != null;

  // "priceTier" field.
  String? _priceTier;
  String get priceTier => _priceTier ?? '';
  bool hasPriceTier() => _priceTier != null;

  // "stopsString" field.
  String? _stopsString;
  String get stopsString => _stopsString ?? '';
  bool hasStopsString() => _stopsString != null;

  // "groupSizeCategory" field.
  String? _groupSizeCategory;
  String get groupSizeCategory => _groupSizeCategory ?? '';
  bool hasGroupSizeCategory() => _groupSizeCategory != null;

  // "budgetCategory" field.
  String? _budgetCategory;
  String get budgetCategory => _budgetCategory ?? '';
  bool hasBudgetCategory() => _budgetCategory != null;

  // "durationCategory" field.
  String? _durationCategory;
  String get durationCategory => _durationCategory ?? '';
  bool hasDurationCategory() => _durationCategory != null;

  // "timeCategory" field.
  String? _timeCategory;
  String get timeCategory => _timeCategory ?? '';
  bool hasTimeCategory() => _timeCategory != null;

  // "transportCategory" field.
  String? _transportCategory;
  String get transportCategory => _transportCategory ?? '';
  bool hasTransportCategory() => _transportCategory != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _durationLabel = snapshotData['durationLabel'] as String?;
    _priceTier = snapshotData['priceTier'] as String?;
    _stopsString = snapshotData['stopsString'] as String?;
    _groupSizeCategory = snapshotData['groupSizeCategory'] as String?;
    _budgetCategory = snapshotData['budgetCategory'] as String?;
    _durationCategory = snapshotData['durationCategory'] as String?;
    _timeCategory = snapshotData['timeCategory'] as String?;
    _transportCategory = snapshotData['transportCategory'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'hackthehood')
      .collection('routes');

  static Stream<RoutesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RoutesRecord.fromSnapshot(s));

  static Future<RoutesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RoutesRecord.fromSnapshot(s));

  static RoutesRecord fromSnapshot(DocumentSnapshot snapshot) => RoutesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RoutesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RoutesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RoutesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RoutesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRoutesRecordData({
  String? title,
  String? durationLabel,
  String? priceTier,
  String? stopsString,
  String? groupSizeCategory,
  String? budgetCategory,
  String? durationCategory,
  String? timeCategory,
  String? transportCategory,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'durationLabel': durationLabel,
      'priceTier': priceTier,
      'stopsString': stopsString,
      'groupSizeCategory': groupSizeCategory,
      'budgetCategory': budgetCategory,
      'durationCategory': durationCategory,
      'timeCategory': timeCategory,
      'transportCategory': transportCategory,
    }.withoutNulls,
  );

  return firestoreData;
}

class RoutesRecordDocumentEquality implements Equality<RoutesRecord> {
  const RoutesRecordDocumentEquality();

  @override
  bool equals(RoutesRecord? e1, RoutesRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.durationLabel == e2?.durationLabel &&
        e1?.priceTier == e2?.priceTier &&
        e1?.stopsString == e2?.stopsString &&
        e1?.groupSizeCategory == e2?.groupSizeCategory &&
        e1?.budgetCategory == e2?.budgetCategory &&
        e1?.durationCategory == e2?.durationCategory &&
        e1?.timeCategory == e2?.timeCategory &&
        e1?.transportCategory == e2?.transportCategory;
  }

  @override
  int hash(RoutesRecord? e) => const ListEquality().hash([
        e?.title,
        e?.durationLabel,
        e?.priceTier,
        e?.stopsString,
        e?.groupSizeCategory,
        e?.budgetCategory,
        e?.durationCategory,
        e?.timeCategory,
        e?.transportCategory
      ]);

  @override
  bool isValidKey(Object? o) => o is RoutesRecord;
}
