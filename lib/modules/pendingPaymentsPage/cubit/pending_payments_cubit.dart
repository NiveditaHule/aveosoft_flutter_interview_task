import 'package:aveosoft_test/modules/pendingPaymentsPage/cubit/pending_payments_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api.dart';
import '../../../utils/error_handler.dart';
import '../model/pending_payment_data_entity.dart';

class PendingPaymentsCubit extends Cubit<PendingPaymentsState> {
  final Api api;

  PendingPaymentsCubit(this.api) : super(PendingPaymentsState());

  /// Load first page of pending payments
  Future<void> loadInitialPayments() async {
    emit(state.copyWith(isLoading: true, hasError: false, page: 1));
    try {
      final data = await api.pendingPayments(pageNumber: 1, pageSize: 20);
      final entity = PendingPaymentDataEntity.fromJson(data);
      emit(state.copyWith(
        payments: entity.payments ?? [],
        isLoading: false,
        hasError: false,
        page: 1,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
  }

  /// Load next page and append data
  Future<void> loadNextPage() async {
    if (state.isLoading) return;
    final nextPage = state.page + 1;
    emit(state.copyWith(isLoading: true));
    try {
      final data =
          await api.pendingPayments(pageNumber: nextPage, pageSize: 20);
      final entity = PendingPaymentDataEntity.fromJson(data);

      final updatedPayments =
          List<PendingPaymentDataPayments>.from(state.payments);
      if (entity.payments != null) {
        updatedPayments.addAll(entity.payments!);
      }
      emit(state.copyWith(
        payments: updatedPayments,
        isLoading: false,
        hasError: false,
        page: nextPage,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
  }

  /// Refresh list (re-fetch page 1)
  Future<void> refreshPayments() async {
    try {
      final data = await api.pendingPayments(pageNumber: 1, pageSize: 20);
      final entity = PendingPaymentDataEntity.fromJson(data);
      emit(state.copyWith(
        payments: entity.payments ?? [],
        isLoading: false,
        hasError: false,
        page: 1,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
  }
}
