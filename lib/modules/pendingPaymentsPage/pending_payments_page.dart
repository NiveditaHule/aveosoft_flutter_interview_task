import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../component/no_record_found.dart';
import '../../di/ab_injector.dart';
import 'component/pending_payment_card.dart';
import 'cubit/pending_payments_cubit.dart';
import 'cubit/pending_payments_state.dart';

class PendingPaymentsPage extends StatelessWidget {
  const PendingPaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          PendingPaymentsCubit(ABInjector.I<Api>())..loadInitialPayments(),
      child: const PendingPaymentsView(),
    );
  }
}

class PendingPaymentsView extends StatelessWidget {
  const PendingPaymentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pending Payments')),
      body: BlocBuilder<PendingPaymentsCubit, PendingPaymentsState>(
        builder: (context, state) {
          if (state.isLoading && state.payments.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.hasError && state.payments.isEmpty) {
            return NoRecordFound();
          }
          return RefreshIndicator(
              onRefresh: () =>
                  context.read<PendingPaymentsCubit>().refreshPayments(),
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo.metrics.pixels >=
                      scrollInfo.metrics.maxScrollExtent - 200) {
                    context.read<PendingPaymentsCubit>().loadNextPage();
                  }
                  return false;
                },
                child: ListView.builder(
                  itemCount: state.payments.length,
                  itemBuilder: (context, index) {
                    final payment = state.payments[index];
                    return PendingPaymentCard(
                      payment: payment,
                    );
                  },
                ),
              ));
        },
      ),
    );
  }
}
