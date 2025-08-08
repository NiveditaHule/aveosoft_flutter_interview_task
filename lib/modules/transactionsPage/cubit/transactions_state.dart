import '../model/transactions_data_entity.dart';

class TransactionsState {
  const TransactionsState({
    this.isLoading = false,
    this.errorLoading = false,
    this.errorMessage = '',
    this.transactions = const [],
    this.records,
    this.currentPage = 1,
  });

  final bool isLoading;
  final bool errorLoading;
  final String errorMessage;
  final List<TransactionsDataTransactions> transactions;
  final TransactionsDataRecords? records;
  final int currentPage;

  TransactionsState copyWith({
    bool? isLoading,
    bool? errorLoading,
    String? errorMessage,
    List<TransactionsDataTransactions>? transactions,
    TransactionsDataRecords? records,
    int? currentPage,
  }) =>
      TransactionsState(
        isLoading: isLoading ?? this.isLoading,
        errorLoading: errorLoading ?? this.errorLoading,
        errorMessage: errorMessage ?? this.errorMessage,
        transactions: transactions ?? this.transactions,
        records: records ?? this.records,
        currentPage: currentPage ?? this.currentPage,
      );
}
