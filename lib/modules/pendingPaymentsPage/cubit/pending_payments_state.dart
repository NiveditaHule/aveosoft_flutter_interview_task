import '../model/pending_payment_data_entity.dart';

class PendingPaymentsState {
  final List<PendingPaymentDataPayments> payments;
  final bool isLoading;
  final bool hasError;
  final int page;
  final String? errorMessage;

  PendingPaymentsState({
    this.payments = const [],
    this.isLoading = false,
    this.hasError = false,
    this.page = 1,
    this.errorMessage,
  });

  PendingPaymentsState copyWith({
    List<PendingPaymentDataPayments>? payments,
    bool? isLoading,
    bool? hasError,
    int? page,
    String? errorMessage,
  }) {
    return PendingPaymentsState(
      payments: payments ?? this.payments,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      page: page ?? this.page,
      errorMessage: errorMessage,
    );
  }
}
