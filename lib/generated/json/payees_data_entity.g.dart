import 'package:aveosoft_test/generated/json/base/json_convert_content.dart';
import 'package:aveosoft_test/modules/payeesPage/model/payees_data_entity.dart';

PayeesDataEntity $PayeesDataEntityFromJson(Map<String, dynamic> json) {
  final PayeesDataEntity payeesDataEntity = PayeesDataEntity();
  final PayeesDataRecords? records = jsonConvert.convert<PayeesDataRecords>(
      json['records']);
  if (records != null) {
    payeesDataEntity.records = records;
  }
  final List<PayeesDataPayees>? payees = (json['payees'] as List<dynamic>?)
      ?.map(
          (e) => jsonConvert.convert<PayeesDataPayees>(e) as PayeesDataPayees)
      .toList();
  if (payees != null) {
    payeesDataEntity.payees = payees;
  }
  return payeesDataEntity;
}

Map<String, dynamic> $PayeesDataEntityToJson(PayeesDataEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['records'] = entity.records?.toJson();
  data['payees'] = entity.payees?.map((v) => v.toJson()).toList();
  return data;
}

extension PayeesDataEntityExtension on PayeesDataEntity {
  PayeesDataEntity copyWith({
    PayeesDataRecords? records,
    List<PayeesDataPayees>? payees,
  }) {
    return PayeesDataEntity()
      ..records = records ?? this.records
      ..payees = payees ?? this.payees;
  }
}

PayeesDataRecords $PayeesDataRecordsFromJson(Map<String, dynamic> json) {
  final PayeesDataRecords payeesDataRecords = PayeesDataRecords();
  final int? totalRecords = jsonConvert.convert<int>(json['totalRecords']);
  if (totalRecords != null) {
    payeesDataRecords.totalRecords = totalRecords;
  }
  final int? pageNumber = jsonConvert.convert<int>(json['pageNumber']);
  if (pageNumber != null) {
    payeesDataRecords.pageNumber = pageNumber;
  }
  final int? pageSize = jsonConvert.convert<int>(json['pageSize']);
  if (pageSize != null) {
    payeesDataRecords.pageSize = pageSize;
  }
  return payeesDataRecords;
}

Map<String, dynamic> $PayeesDataRecordsToJson(PayeesDataRecords entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['totalRecords'] = entity.totalRecords;
  data['pageNumber'] = entity.pageNumber;
  data['pageSize'] = entity.pageSize;
  return data;
}

extension PayeesDataRecordsExtension on PayeesDataRecords {
  PayeesDataRecords copyWith({
    int? totalRecords,
    int? pageNumber,
    int? pageSize,
  }) {
    return PayeesDataRecords()
      ..totalRecords = totalRecords ?? this.totalRecords
      ..pageNumber = pageNumber ?? this.pageNumber
      ..pageSize = pageSize ?? this.pageSize;
  }
}

PayeesDataPayees $PayeesDataPayeesFromJson(Map<String, dynamic> json) {
  final PayeesDataPayees payeesDataPayees = PayeesDataPayees();
  final String? id = jsonConvert.convert<String>(json['id']);
  if (id != null) {
    payeesDataPayees.id = id;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    payeesDataPayees.name = name;
  }
  final String? accountNumber = jsonConvert.convert<String>(
      json['accountNumber']);
  if (accountNumber != null) {
    payeesDataPayees.accountNumber = accountNumber;
  }
  final String? sortCode = jsonConvert.convert<String>(json['sortCode']);
  if (sortCode != null) {
    payeesDataPayees.sortCode = sortCode;
  }
  final String? reference = jsonConvert.convert<String>(json['reference']);
  if (reference != null) {
    payeesDataPayees.reference = reference;
  }
  return payeesDataPayees;
}

Map<String, dynamic> $PayeesDataPayeesToJson(PayeesDataPayees entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['name'] = entity.name;
  data['accountNumber'] = entity.accountNumber;
  data['sortCode'] = entity.sortCode;
  data['reference'] = entity.reference;
  return data;
}

extension PayeesDataPayeesExtension on PayeesDataPayees {
  PayeesDataPayees copyWith({
    String? id,
    String? name,
    String? accountNumber,
    String? sortCode,
    String? reference,
  }) {
    return PayeesDataPayees()
      ..id = id ?? this.id
      ..name = name ?? this.name
      ..accountNumber = accountNumber ?? this.accountNumber
      ..sortCode = sortCode ?? this.sortCode
      ..reference = reference ?? this.reference;
  }
}