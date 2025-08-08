import 'package:aveosoft_test/generated/json/base/json_field.dart';
import 'package:aveosoft_test/generated/json/pending_payment_data_entity.g.dart';
import 'dart:convert';
export 'package:aveosoft_test/generated/json/pending_payment_data_entity.g.dart';

@JsonSerializable()
class PendingPaymentDataEntity {
	PendingPaymentDataRecords? records;
	List<PendingPaymentDataPayments>? payments;

	PendingPaymentDataEntity();

	factory PendingPaymentDataEntity.fromJson(Map<String, dynamic> json) => $PendingPaymentDataEntityFromJson(json);

	Map<String, dynamic> toJson() => $PendingPaymentDataEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PendingPaymentDataRecords {
	int? pageNumber;
	int? pageSize;
	int? totalRecords;

	PendingPaymentDataRecords();

	factory PendingPaymentDataRecords.fromJson(Map<String, dynamic> json) => $PendingPaymentDataRecordsFromJson(json);

	Map<String, dynamic> toJson() => $PendingPaymentDataRecordsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PendingPaymentDataPayments {
	double? amount;
	String? id;
	String? payeeId;
	String? reference;
	String? walletId;
	PendingPaymentDataPaymentsSchedule? schedule;

	PendingPaymentDataPayments();

	factory PendingPaymentDataPayments.fromJson(Map<String, dynamic> json) => $PendingPaymentDataPaymentsFromJson(json);

	Map<String, dynamic> toJson() => $PendingPaymentDataPaymentsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PendingPaymentDataPaymentsSchedule {
	String? frequency;
	String? startDate;

	PendingPaymentDataPaymentsSchedule();

	factory PendingPaymentDataPaymentsSchedule.fromJson(Map<String, dynamic> json) => $PendingPaymentDataPaymentsScheduleFromJson(json);

	Map<String, dynamic> toJson() => $PendingPaymentDataPaymentsScheduleToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}