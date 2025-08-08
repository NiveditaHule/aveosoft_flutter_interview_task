import 'package:aveosoft_test/generated/json/base/json_convert_content.dart';
import 'package:aveosoft_test/modules/transactionsPage/model/transactions_data_entity.dart';

TransactionsDataEntity $TransactionsDataEntityFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataEntity transactionsDataEntity = TransactionsDataEntity();
  final List<
      TransactionsDataTransactions>? transactions = (json['transactions'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<TransactionsDataTransactions>(
          e) as TransactionsDataTransactions).toList();
  if (transactions != null) {
    transactionsDataEntity.transactions = transactions;
  }
  final TransactionsDataRecords? records = jsonConvert.convert<
      TransactionsDataRecords>(json['records']);
  if (records != null) {
    transactionsDataEntity.records = records;
  }
  return transactionsDataEntity;
}

Map<String, dynamic> $TransactionsDataEntityToJson(
    TransactionsDataEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['transactions'] = entity.transactions?.map((v) => v.toJson()).toList();
  data['records'] = entity.records?.toJson();
  return data;
}

extension TransactionsDataEntityExtension on TransactionsDataEntity {
  TransactionsDataEntity copyWith({
    List<TransactionsDataTransactions>? transactions,
    TransactionsDataRecords? records,
  }) {
    return TransactionsDataEntity()
      ..transactions = transactions ?? this.transactions
      ..records = records ?? this.records;
  }
}

TransactionsDataTransactions $TransactionsDataTransactionsFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataTransactions transactionsDataTransactions = TransactionsDataTransactions();
  final double? amount = jsonConvert.convert<double>(json['amount']);
  if (amount != null) {
    transactionsDataTransactions.amount = amount;
  }
  final String? transactionId = jsonConvert.convert<String>(
      json['transactionId']);
  if (transactionId != null) {
    transactionsDataTransactions.transactionId = transactionId;
  }
  final String? transactionReference = jsonConvert.convert<String>(
      json['transactionReference']);
  if (transactionReference != null) {
    transactionsDataTransactions.transactionReference = transactionReference;
  }
  final String? transactionType = jsonConvert.convert<String>(
      json['transactionType']);
  if (transactionType != null) {
    transactionsDataTransactions.transactionType = transactionType;
  }
  final double? balance = jsonConvert.convert<double>(json['balance']);
  if (balance != null) {
    transactionsDataTransactions.balance = balance;
  }
  final double? availableBalance = jsonConvert.convert<double>(
      json['availableBalance']);
  if (availableBalance != null) {
    transactionsDataTransactions.availableBalance = availableBalance;
  }
  final String? debitCreditCode = jsonConvert.convert<String>(
      json['debitCreditCode']);
  if (debitCreditCode != null) {
    transactionsDataTransactions.debitCreditCode = debitCreditCode;
  }
  final String? transactionTypeClient = jsonConvert.convert<String>(
      json['transactionTypeClient']);
  if (transactionTypeClient != null) {
    transactionsDataTransactions.transactionTypeClient = transactionTypeClient;
  }
  final String? transactionTimestamp = jsonConvert.convert<String>(
      json['transactionTimestamp']);
  if (transactionTimestamp != null) {
    transactionsDataTransactions.transactionTimestamp = transactionTimestamp;
  }
  final String? iconType = jsonConvert.convert<String>(json['iconType']);
  if (iconType != null) {
    transactionsDataTransactions.iconType = iconType;
  }
  final TransactionsDataTransactionsConversion? conversion = jsonConvert
      .convert<TransactionsDataTransactionsConversion>(json['conversion']);
  if (conversion != null) {
    transactionsDataTransactions.conversion = conversion;
  }
  final bool? scheduled = jsonConvert.convert<bool>(json['scheduled']);
  if (scheduled != null) {
    transactionsDataTransactions.scheduled = scheduled;
  }
  final String? subTransactionType = jsonConvert.convert<String>(
      json['subTransactionType']);
  if (subTransactionType != null) {
    transactionsDataTransactions.subTransactionType = subTransactionType;
  }
  final String? creditorName = jsonConvert.convert<String>(
      json['creditorName']);
  if (creditorName != null) {
    transactionsDataTransactions.creditorName = creditorName;
  }
  final List<TransactionsDataTransactionsFees>? fees = (json['fees'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<TransactionsDataTransactionsFees>(
          e) as TransactionsDataTransactionsFees).toList();
  if (fees != null) {
    transactionsDataTransactions.fees = fees;
  }
  final String? counterpartyName = jsonConvert.convert<String>(
      json['counterpartyName']);
  if (counterpartyName != null) {
    transactionsDataTransactions.counterpartyName = counterpartyName;
  }
  return transactionsDataTransactions;
}

Map<String, dynamic> $TransactionsDataTransactionsToJson(
    TransactionsDataTransactions entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['amount'] = entity.amount;
  data['transactionId'] = entity.transactionId;
  data['transactionReference'] = entity.transactionReference;
  data['transactionType'] = entity.transactionType;
  data['balance'] = entity.balance;
  data['availableBalance'] = entity.availableBalance;
  data['debitCreditCode'] = entity.debitCreditCode;
  data['transactionTypeClient'] = entity.transactionTypeClient;
  data['transactionTimestamp'] = entity.transactionTimestamp;
  data['iconType'] = entity.iconType;
  data['conversion'] = entity.conversion?.toJson();
  data['scheduled'] = entity.scheduled;
  data['subTransactionType'] = entity.subTransactionType;
  data['creditorName'] = entity.creditorName;
  data['fees'] = entity.fees?.map((v) => v.toJson()).toList();
  data['counterpartyName'] = entity.counterpartyName;
  return data;
}

extension TransactionsDataTransactionsExtension on TransactionsDataTransactions {
  TransactionsDataTransactions copyWith({
    double? amount,
    String? transactionId,
    String? transactionReference,
    String? transactionType,
    double? balance,
    double? availableBalance,
    String? debitCreditCode,
    String? transactionTypeClient,
    String? transactionTimestamp,
    String? iconType,
    TransactionsDataTransactionsConversion? conversion,
    bool? scheduled,
    String? subTransactionType,
    String? creditorName,
    List<TransactionsDataTransactionsFees>? fees,
    String? counterpartyName,
  }) {
    return TransactionsDataTransactions()
      ..amount = amount ?? this.amount
      ..transactionId = transactionId ?? this.transactionId
      ..transactionReference = transactionReference ?? this.transactionReference
      ..transactionType = transactionType ?? this.transactionType
      ..balance = balance ?? this.balance
      ..availableBalance = availableBalance ?? this.availableBalance
      ..debitCreditCode = debitCreditCode ?? this.debitCreditCode
      ..transactionTypeClient = transactionTypeClient ??
          this.transactionTypeClient
      ..transactionTimestamp = transactionTimestamp ?? this.transactionTimestamp
      ..iconType = iconType ?? this.iconType
      ..conversion = conversion ?? this.conversion
      ..scheduled = scheduled ?? this.scheduled
      ..subTransactionType = subTransactionType ?? this.subTransactionType
      ..creditorName = creditorName ?? this.creditorName
      ..fees = fees ?? this.fees
      ..counterpartyName = counterpartyName ?? this.counterpartyName;
  }
}

TransactionsDataTransactionsConversion $TransactionsDataTransactionsConversionFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataTransactionsConversion transactionsDataTransactionsConversion = TransactionsDataTransactionsConversion();
  final double? amount = jsonConvert.convert<double>(json['amount']);
  if (amount != null) {
    transactionsDataTransactionsConversion.amount = amount;
  }
  final String? currencyCode = jsonConvert.convert<String>(
      json['currencyCode']);
  if (currencyCode != null) {
    transactionsDataTransactionsConversion.currencyCode = currencyCode;
  }
  final String? rate = jsonConvert.convert<String>(json['rate']);
  if (rate != null) {
    transactionsDataTransactionsConversion.rate = rate;
  }
  return transactionsDataTransactionsConversion;
}

Map<String, dynamic> $TransactionsDataTransactionsConversionToJson(
    TransactionsDataTransactionsConversion entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['amount'] = entity.amount;
  data['currencyCode'] = entity.currencyCode;
  data['rate'] = entity.rate;
  return data;
}

extension TransactionsDataTransactionsConversionExtension on TransactionsDataTransactionsConversion {
  TransactionsDataTransactionsConversion copyWith({
    double? amount,
    String? currencyCode,
    String? rate,
  }) {
    return TransactionsDataTransactionsConversion()
      ..amount = amount ?? this.amount
      ..currencyCode = currencyCode ?? this.currencyCode
      ..rate = rate ?? this.rate;
  }
}

TransactionsDataTransactionsFees $TransactionsDataTransactionsFeesFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataTransactionsFees transactionsDataTransactionsFees = TransactionsDataTransactionsFees();
  final TransactionsDataTransactionsFeesCharge? charge = jsonConvert.convert<
      TransactionsDataTransactionsFeesCharge>(json['charge']);
  if (charge != null) {
    transactionsDataTransactionsFees.charge = charge;
  }
  final String? transactionId = jsonConvert.convert<String>(
      json['transactionId']);
  if (transactionId != null) {
    transactionsDataTransactionsFees.transactionId = transactionId;
  }
  final double? totalFeeCharged = jsonConvert.convert<double>(
      json['totalFeeCharged']);
  if (totalFeeCharged != null) {
    transactionsDataTransactionsFees.totalFeeCharged = totalFeeCharged;
  }
  final String? currency = jsonConvert.convert<String>(json['currency']);
  if (currency != null) {
    transactionsDataTransactionsFees.currency = currency;
  }
  return transactionsDataTransactionsFees;
}

Map<String, dynamic> $TransactionsDataTransactionsFeesToJson(
    TransactionsDataTransactionsFees entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['charge'] = entity.charge?.toJson();
  data['transactionId'] = entity.transactionId;
  data['totalFeeCharged'] = entity.totalFeeCharged;
  data['currency'] = entity.currency;
  return data;
}

extension TransactionsDataTransactionsFeesExtension on TransactionsDataTransactionsFees {
  TransactionsDataTransactionsFees copyWith({
    TransactionsDataTransactionsFeesCharge? charge,
    String? transactionId,
    double? totalFeeCharged,
    String? currency,
  }) {
    return TransactionsDataTransactionsFees()
      ..charge = charge ?? this.charge
      ..transactionId = transactionId ?? this.transactionId
      ..totalFeeCharged = totalFeeCharged ?? this.totalFeeCharged
      ..currency = currency ?? this.currency;
  }
}

TransactionsDataTransactionsFeesCharge $TransactionsDataTransactionsFeesChargeFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataTransactionsFeesCharge transactionsDataTransactionsFeesCharge = TransactionsDataTransactionsFeesCharge();
  final int? percentage = jsonConvert.convert<int>(json['percentage']);
  if (percentage != null) {
    transactionsDataTransactionsFeesCharge.percentage = percentage;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    transactionsDataTransactionsFeesCharge.description = description;
  }
  final double? fixedAmount = jsonConvert.convert<double>(json['fixedAmount']);
  if (fixedAmount != null) {
    transactionsDataTransactionsFeesCharge.fixedAmount = fixedAmount;
  }
  final String? currency = jsonConvert.convert<String>(json['currency']);
  if (currency != null) {
    transactionsDataTransactionsFeesCharge.currency = currency;
  }
  return transactionsDataTransactionsFeesCharge;
}

Map<String, dynamic> $TransactionsDataTransactionsFeesChargeToJson(
    TransactionsDataTransactionsFeesCharge entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['percentage'] = entity.percentage;
  data['description'] = entity.description;
  data['fixedAmount'] = entity.fixedAmount;
  data['currency'] = entity.currency;
  return data;
}

extension TransactionsDataTransactionsFeesChargeExtension on TransactionsDataTransactionsFeesCharge {
  TransactionsDataTransactionsFeesCharge copyWith({
    int? percentage,
    String? description,
    double? fixedAmount,
    String? currency,
  }) {
    return TransactionsDataTransactionsFeesCharge()
      ..percentage = percentage ?? this.percentage
      ..description = description ?? this.description
      ..fixedAmount = fixedAmount ?? this.fixedAmount
      ..currency = currency ?? this.currency;
  }
}

TransactionsDataRecords $TransactionsDataRecordsFromJson(
    Map<String, dynamic> json) {
  final TransactionsDataRecords transactionsDataRecords = TransactionsDataRecords();
  final int? totalRecords = jsonConvert.convert<int>(json['totalRecords']);
  if (totalRecords != null) {
    transactionsDataRecords.totalRecords = totalRecords;
  }
  final int? pageNumber = jsonConvert.convert<int>(json['pageNumber']);
  if (pageNumber != null) {
    transactionsDataRecords.pageNumber = pageNumber;
  }
  final int? pageSize = jsonConvert.convert<int>(json['pageSize']);
  if (pageSize != null) {
    transactionsDataRecords.pageSize = pageSize;
  }
  return transactionsDataRecords;
}

Map<String, dynamic> $TransactionsDataRecordsToJson(
    TransactionsDataRecords entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['totalRecords'] = entity.totalRecords;
  data['pageNumber'] = entity.pageNumber;
  data['pageSize'] = entity.pageSize;
  return data;
}

extension TransactionsDataRecordsExtension on TransactionsDataRecords {
  TransactionsDataRecords copyWith({
    int? totalRecords,
    int? pageNumber,
    int? pageSize,
  }) {
    return TransactionsDataRecords()
      ..totalRecords = totalRecords ?? this.totalRecords
      ..pageNumber = pageNumber ?? this.pageNumber
      ..pageSize = pageSize ?? this.pageSize;
  }
}