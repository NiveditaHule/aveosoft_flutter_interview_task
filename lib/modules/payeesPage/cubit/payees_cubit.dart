import 'package:aveosoft_test/modules/payeesPage/cubit/payees_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api.dart';
import '../../../utils/error_handler.dart';
import '../model/payees_data_entity.dart';

class PayeesCubit extends Cubit<PayeesState> {
  final Api api;
  bool isFetching = false;

  PayeesCubit(this.api) : super(PayeesState());

  /// Load first page of payees
  Future<void> loadInitialPayees() async {
    emit(state.copyWith(isLoading: true, hasError: false));
    try {
      final json = await api.getPayees(pageNumber: 1, pageSize: 100);
      final entity = PayeesDataEntity.fromJson(json);

      emit(state.copyWith(
        isLoading: false,
        payees: entity.payees ?? [],
        currentPage: entity.records?.pageNumber ?? 1,
        totalRecords: entity.records?.totalRecords ?? 0,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
  }

  /// Load next page of payees and append
  Future<void> loadNextPage() async {
    if (isFetching || state.payees.length >= state.totalRecords) return;
    isFetching = true;
    try {
      final nextPage = state.currentPage + 1;
      final json = await api.getPayees(pageNumber: nextPage, pageSize: 100);
      final entity = PayeesDataEntity.fromJson(json);

      final updatedPayees = List<PayeesDataPayees>.from(state.payees);
      if (entity.payees != null) {
        updatedPayees.addAll(entity.payees!);
      }
      emit(state.copyWith(
        payees: updatedPayees,
        currentPage: entity.records?.pageNumber ?? nextPage,
        totalRecords: entity.records?.totalRecords ?? state.totalRecords,
        hasError: false,
      ));
      // emit(state.copyWith(
      //   payees: [...state.payees, ...?entity.payees],
      //   currentPage: entity.records?.pageNumber ?? nextPage,
      //   totalRecords: entity.records?.totalRecords ?? state.totalRecords,
      // ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
    isFetching = false;
  }

  /// Refresh payees list (pull-to-refresh)
  Future<void> refreshPayees() async {
    try {
      final json = await api.getPayees(pageNumber: 1, pageSize: 100);
      final entity = PayeesDataEntity.fromJson(json);
      emit(state.copyWith(
        payees: entity.payees ?? [],
        currentPage: 1,
        totalRecords: entity.records?.totalRecords ?? 0,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, hasError: true, errorMessage: getErrorMessage(e)));
    }
  }
}
