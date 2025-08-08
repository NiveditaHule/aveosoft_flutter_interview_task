import 'package:aveosoft_test/generated/json/base/json_convert_content.dart';
import 'package:aveosoft_test/modules/pendingPaymentsPage/model/pending_payment_data_entity.dart';

PendingPaymentDataEntity $PendingPaymentDataEntityFromJson(
    Map<String, dynamic> json) {
  final PendingPaymentDataEntity pendingPaymentDataEntity = PendingPaymentDataEntity();
  final PendingPaymentDataRecords? records = jsonConvert.convert<
      PendingPaymentDataRecords>(json['records']);
  if (records != null) {
    pendingPaymentDataEntity.records = records;
  }
  final List<PendingPaymentDataPayments>? payments = (json['payments'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<PendingPaymentDataPayments>(
          e) as PendingPaymentDataPayments).toList();
  if (payments != null) {
    pendingPaymentDataEntity.payments = payments;
  }
  return pendingPaymentDataEntity;
}

Map<String, dynamic> $PendingPaymentDataEntityToJson(
    PendingPaymentDataEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['records'] = entity.records?.toJson();
  data['payments'] = entity.payments?.map((v) => v.toJson()).toList();
  return data;
}

extension PendingPaymentDataEntityExtension on PendingPaymentDataEntity {
  PendingPaymentDataEntity copyWith({
    PendingPaymentDataRecords? records,
    List<PendingPaymentDataPayments>? payments,
  }) {
    return PendingPaymentDataEntity()
      ..records = records ?? this.records
      ..payments = payments ?? this.payments;
  }
}

PendingPaymentDataRecords $PendingPaymentDataRecordsFromJson(
    Map<String, dynamic> json) {
  final PendingPaymentDataRecords pendingPaymentDataRecords = PendingPaymentDataRecords();
  final int? pageNumber = jsonConvert.convert<int>(json['pageNumber']);
  if (pageNumber != null) {
    pendingPaymentDataRecords.pageNumber = pageNumber;
  }
  final int? pageSize = jsonConvert.convert<int>(json['pageSize']);
  if (pageSize != null) {
    pendingPaymentDataRecords.pageSize = pageSize;
  }
  final int? totalRecords = jsonConvert.convert<int>(json['totalRecords']);
  if (totalRecords != null) {
    pendingPaymentDataRecords.totalRecords = totalRecords;
  }
  return pendingPaymentDataRecords;
}

Map<String, dynamic> $PendingPaymentDataRecordsToJson(
    PendingPaymentDataRecords entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['pageNumber'] = entity.pageNumber;
  data['pageSize'] = entity.pageSize;
  data['totalRecords'] = entity.totalRecords;
  return data;
}

extension PendingPaymentDataRecordsExtension on PendingPaymentDataRecords {
  PendingPaymentDataRecords copyWith({
    int? pageNumber,
    int? pageSize,
    int? totalRecords,
  }) {
    return PendingPaymentDataRecords()
      ..pageNumber = pageNumber ?? this.pageNumber
      ..pageSize = pageSize ?? this.pageSize
      ..totalRecords = totalRecords ?? this.totalRecords;
  }
}

PendingPaymentDataPayments $PendingPaymentDataPaymentsFromJson(
    Map<String, dynamic> json) {
  final PendingPaymentDataPayments pendingPaymentDataPayments = PendingPaymentDataPayments();
  final double? amount = jsonConvert.convert<double>(json['amount']);
  if (amount != null) {
    pendingPaymentDataPayments.amount = amount;
  }
  final String? id = jsonConvert.convert<String>(json['id']);
  if (id != null) {
    pendingPaymentDataPayments.id = id;
  }
  final String? payeeId = jsonConvert.convert<String>(json['payeeId']);
  if (payeeId != null) {
    pendingPaymentDataPayments.payeeId = payeeId;
  }
  final String? reference = jsonConvert.convert<String>(json['reference']);
  if (reference != null) {
    pendingPaymentDataPayments.reference = reference;
  }
  final String? walletId = jsonConvert.convert<String>(json['walletId']);
  if (walletId != null) {
    pendingPaymentDataPayments.walletId = walletId;
  }
  final PendingPaymentDataPaymentsSchedule? schedule = jsonConvert.convert<
      PendingPaymentDataPaymentsSchedule>(json['schedule']);
  if (schedule != null) {
    pendingPaymentDataPayments.schedule = schedule;
  }
  return pendingPaymentDataPayments;
}

Map<String, dynamic> $PendingPaymentDataPaymentsToJson(
    PendingPaymentDataPayments entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['amount'] = entity.amount;
  data['id'] = entity.id;
  data['payeeId'] = entity.payeeId;
  data['reference'] = entity.reference;
  data['walletId'] = entity.walletId;
  data['schedule'] = entity.schedule?.toJson();
  return data;
}

extension PendingPaymentDataPaymentsExtension on PendingPaymentDataPayments {
  PendingPaymentDataPayments copyWith({
    double? amount,
    String? id,
    String? payeeId,
    String? reference,
    String? walletId,
    PendingPaymentDataPaymentsSchedule? schedule,
  }) {
    return PendingPaymentDataPayments()
      ..amount = amount ?? this.amount
      ..id = id ?? this.id
      ..payeeId = payeeId ?? this.payeeId
      ..reference = reference ?? this.reference
      ..walletId = walletId ?? this.walletId
      ..schedule = schedule ?? this.schedule;
  }
}

PendingPaymentDataPaymentsSchedule $PendingPaymentDataPaymentsScheduleFromJson(
    Map<String, dynamic> json) {
  final PendingPaymentDataPaymentsSchedule pendingPaymentDataPaymentsSchedule = PendingPaymentDataPaymentsSchedule();
  final String? frequency = jsonConvert.convert<String>(json['frequency']);
  if (frequency != null) {
    pendingPaymentDataPaymentsSchedule.frequency = frequency;
  }
  final String? startDate = jsonConvert.convert<String>(json['startDate']);
  if (startDate != null) {
    pendingPaymentDataPaymentsSchedule.startDate = startDate;
  }
  return pendingPaymentDataPaymentsSchedule;
}

Map<String, dynamic> $PendingPaymentDataPaymentsScheduleToJson(
    PendingPaymentDataPaymentsSchedule entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['frequency'] = entity.frequency;
  data['startDate'] = entity.startDate;
  return data;
}

extension PendingPaymentDataPaymentsScheduleExtension on PendingPaymentDataPaymentsSchedule {
  PendingPaymentDataPaymentsSchedule copyWith({
    String? frequency,
    String? startDate,
  }) {
    return PendingPaymentDataPaymentsSchedule()
      ..frequency = frequency ?? this.frequency
      ..startDate = startDate ?? this.startDate;
  }
}