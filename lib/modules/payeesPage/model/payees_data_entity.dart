import 'package:aveosoft_test/generated/json/base/json_field.dart';
import 'package:aveosoft_test/generated/json/payees_data_entity.g.dart';
import 'dart:convert';
export 'package:aveosoft_test/generated/json/payees_data_entity.g.dart';

@JsonSerializable()
class PayeesDataEntity {
	PayeesDataRecords? records;
	List<PayeesDataPayees>? payees;

	PayeesDataEntity();

	factory PayeesDataEntity.fromJson(Map<String, dynamic> json) => $PayeesDataEntityFromJson(json);

	Map<String, dynamic> toJson() => $PayeesDataEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PayeesDataRecords {
	int? totalRecords;
	int? pageNumber;
	int? pageSize;

	PayeesDataRecords();

	factory PayeesDataRecords.fromJson(Map<String, dynamic> json) => $PayeesDataRecordsFromJson(json);

	Map<String, dynamic> toJson() => $PayeesDataRecordsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PayeesDataPayees {
	String? id;
	String? name;
	String? accountNumber;
	String? sortCode;
	String? reference;

	PayeesDataPayees();

	factory PayeesDataPayees.fromJson(Map<String, dynamic> json) => $PayeesDataPayeesFromJson(json);

	Map<String, dynamic> toJson() => $PayeesDataPayeesToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}