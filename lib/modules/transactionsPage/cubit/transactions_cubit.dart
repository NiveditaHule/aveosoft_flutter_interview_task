import 'package:aveosoft_test/modules/transactionsPage/cubit/transactions_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api.dart';
import '../../../utils/error_handler.dart';
import '../model/transactions_data_entity.dart';

class TransactionsCubit extends Cubit<TransactionsState> {
  final Api _api;

  TransactionsCubit(this._api) : super(const TransactionsState());

  /// Load the first page of transactions (Page 1)
  Future<void> loadInitialTransactions() async {
    emit(state.copyWith(isLoading: true, errorLoading: false));

    try {
      // API call to fetch first page
      final rawData = await _api.getPaymentTransactions(
        pageNumber: 1,
        pageSize: 100,
      );

      // Parse response
      final transactionsData = TransactionsDataEntity.fromJson(rawData);

      // Emit new state with fresh data
      emit(state.copyWith(
        isLoading: false,
        transactions: transactionsData.transactions ?? [],
        records: transactionsData.records,
        currentPage: 1,
      ));
    } catch (error) {
      final errorMessage = getErrorMessage(error);

      emit(state.copyWith(
        isLoading: false,
        errorLoading: true,
        errorMessage: errorMessage,
      ));
    }
  }

  /// Load next page of transactions (pagination)
  Future<void> loadNextPageOfTransactions() async {
    if (state.isLoading) return;

    final nextPage = state.currentPage + 1;

    // Optional limit check
    if (nextPage > 100) return;

    emit(state.copyWith(isLoading: true));

    try {
      // API call to fetch next page
      final rawData = await _api.getPaymentTransactions(
        pageNumber: nextPage,
        pageSize: 100,
      );

      final transactionsData = TransactionsDataEntity.fromJson(rawData);

      // Combine current and new transactions
      final updatedTransactions =
          List<TransactionsDataTransactions>.from(state.transactions);
      if (transactionsData.transactions != null) {
        updatedTransactions.addAll(transactionsData.transactions!);
      }

      emit(state.copyWith(
        isLoading: false,
        transactions: updatedTransactions,
        records: transactionsData.records,
        currentPage: nextPage,
      ));
    } catch (error) {
      final errorMessage = getErrorMessage(error);

      emit(state.copyWith(
        isLoading: false,
        errorLoading: true,
        errorMessage: errorMessage,
      ));
    }
  }

  /// Refresh transactions from page 1 (like pull-to-refresh)
  Future<void> refreshTransactions() async {
    emit(state.copyWith(isLoading: true, errorLoading: false));

    try {
      // API call for page 1 again
      final rawData = await _api.getPaymentTransactions(
        pageNumber: 1,
        pageSize: 100,
      );

      final transactionsData = TransactionsDataEntity.fromJson(rawData);

      emit(state.copyWith(
        isLoading: false,
        transactions: transactionsData.transactions ?? [],
        records: transactionsData.records,
        currentPage: 1,
      ));
    } catch (error) {
      final errorMessage = getErrorMessage(error);

      // Do not clear old transactions on refresh failure
      emit(state.copyWith(
        isLoading: false,
        errorLoading: true,
        errorMessage: errorMessage,
      ));
    }
  }
}
