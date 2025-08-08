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
                    // return Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    //   child: Card(
                    //     elevation: 2,
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(16),
                    //     ),
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(16),
                    //       child: Row(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: [
                    //           // Avatar with first letter or icon
                    //           Container(
                    //             width: 40,
                    //             height: 40,
                    //             decoration: BoxDecoration(
                    //               color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    //               shape: BoxShape.circle,
                    //             ),
                    //             child: Icon(Icons.payment,
                    //                 color: Theme.of(context).colorScheme.primary),
                    //           ),
                    //           const SizedBox(width: 12),
                    //
                    //           // Payment details
                    //           Expanded(
                    //             child: Column(
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 // Reference title
                    //                 Text(
                    //                   payment.reference ?? 'No Reference',
                    //                   style: TextStyle(
                    //                     fontWeight: FontWeight.bold,
                    //                     fontSize: 16,
                    //                     color: Theme.of(context).colorScheme.onSurface,
                    //                   ),
                    //                 ),
                    //                 const SizedBox(height: 4),
                    //
                    //                 // Amount
                    //                 Text(
                    //                   'Amount: ₹${payment.amount?.toStringAsFixed(2) ?? '0.00'}',
                    //                   style: TextStyle(
                    //                     fontSize: 14,
                    //                     color: Theme.of(context).colorScheme.onSurfaceVariant,
                    //                   ),
                    //                 ),
                    //
                    //                 // Frequency
                    //                 if (payment.schedule?.frequency != null)
                    //                   Text(
                    //                     'Frequency: ${payment.schedule?.frequency}',
                    //                     style: TextStyle(
                    //                       fontSize: 12,
                    //                       color: Theme.of(context)
                    //                           .colorScheme
                    //                           .onSurfaceVariant
                    //                           .withOpacity(0.8),
                    //                     ),
                    //                   ),
                    //               ],
                    //             ),
                    //           ),
                    //
                    //           // Start date
                    //           Column(
                    //             crossAxisAlignment: CrossAxisAlignment.end,
                    //             children: [
                    //               Text(
                    //                 'Start Date',
                    //                 style: TextStyle(
                    //                   fontSize: 12,
                    //                   color: Theme.of(context).colorScheme.onSurfaceVariant,
                    //                 ),
                    //               ),
                    //               Text(
                    //                 payment.schedule?.startDate ?? '-',
                    //                 style: TextStyle(
                    //                   fontWeight: FontWeight.w600,
                    //                   fontSize: 13,
                    //                   color: Theme.of(context).colorScheme.primary,
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // );
                  },
                ),
              ));
        },
      ),
    );
  }
}
