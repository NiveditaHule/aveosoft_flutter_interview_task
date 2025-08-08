import '../model/payees_data_entity.dart';

class PayeesState {
  final bool isLoading;
  final List<PayeesDataPayees> payees;
  final int currentPage;
  final int totalRecords;
  final bool hasError;
  final String? errorMessage;

  PayeesState({
    this.isLoading = false,
    this.payees = const [],
    this.currentPage = 1,
    this.totalRecords = 0,
    this.hasError = false,
    this.errorMessage,
  });

  PayeesState copyWith({
    bool? isLoading,
    List<PayeesDataPayees>? payees,
    int? currentPage,
    int? totalRecords,
    bool? hasError,
    String? errorMessage,
  }) {
    return PayeesState(
      isLoading: isLoading ?? this.isLoading,
      payees: payees ?? this.payees,
      currentPage: currentPage ?? this.currentPage,
      totalRecords: totalRecords ?? this.totalRecords,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage,
    );
  }
}
