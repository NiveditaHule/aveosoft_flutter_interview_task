import 'package:aveosoft_test/generated/json/base/json_field.dart';
import 'package:aveosoft_test/generated/json/transactions_data_entity.g.dart';
import 'dart:convert';
export 'package:aveosoft_test/generated/json/transactions_data_entity.g.dart';

@JsonSerializable()
class TransactionsDataEntity {
	List<TransactionsDataTransactions>? transactions;
	TransactionsDataRecords? records;

	TransactionsDataEntity();

	factory TransactionsDataEntity.fromJson(Map<String, dynamic> json) => $TransactionsDataEntityFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TransactionsDataTransactions {
	double? amount;
	String? transactionId;
	String? transactionReference;
	String? transactionType;
	double? balance;
	double? availableBalance;
	String? debitCreditCode;
	String? transactionTypeClient;
	String? transactionTimestamp;
	String? iconType;
	TransactionsDataTransactionsConversion? conversion;
	bool? scheduled;
	String? subTransactionType;
	String? creditorName;
	List<TransactionsDataTransactionsFees>? fees;
	String? counterpartyName;

	TransactionsDataTransactions();

	factory TransactionsDataTransactions.fromJson(Map<String, dynamic> json) => $TransactionsDataTransactionsFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataTransactionsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TransactionsDataTransactionsConversion {
	double? amount;
	String? currencyCode;
	String? rate;

	TransactionsDataTransactionsConversion();

	factory TransactionsDataTransactionsConversion.fromJson(Map<String, dynamic> json) => $TransactionsDataTransactionsConversionFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataTransactionsConversionToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TransactionsDataTransactionsFees {
	TransactionsDataTransactionsFeesCharge? charge;
	String? transactionId;
	double? totalFeeCharged;
	String? currency;

	TransactionsDataTransactionsFees();

	factory TransactionsDataTransactionsFees.fromJson(Map<String, dynamic> json) => $TransactionsDataTransactionsFeesFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataTransactionsFeesToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TransactionsDataTransactionsFeesCharge {
	int? percentage;
	String? description;
	double? fixedAmount;
	String? currency;

	TransactionsDataTransactionsFeesCharge();

	factory TransactionsDataTransactionsFeesCharge.fromJson(Map<String, dynamic> json) => $TransactionsDataTransactionsFeesChargeFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataTransactionsFeesChargeToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class TransactionsDataRecords {
	int? totalRecords;
	int? pageNumber;
	int? pageSize;

	TransactionsDataRecords();

	factory TransactionsDataRecords.fromJson(Map<String, dynamic> json) => $TransactionsDataRecordsFromJson(json);

	Map<String, dynamic> toJson() => $TransactionsDataRecordsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}