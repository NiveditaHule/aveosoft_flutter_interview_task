import 'package:aveosoft_test/api.dart';
import 'package:aveosoft_test/di/ab_injector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../component/no_record_found.dart';
import 'component/transactionCard.dart';
import 'cubit/transactions_cubit.dart';
import 'cubit/transactions_state.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          TransactionsCubit(ABInjector.I<Api>())..loadInitialTransactions(),
      child: const TransactionsView(),
    );
  }
}

class TransactionsView extends StatelessWidget {
  const TransactionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (context, state) {
          if (state.isLoading && state.transactions.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorLoading) {
            return NoRecordFound();
          }

          return RefreshIndicator(
              onRefresh: () async {
                await context.read<TransactionsCubit>().refreshTransactions();
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo.metrics.pixels >=
                      scrollInfo.metrics.maxScrollExtent - 200) {
                    context
                        .read<TransactionsCubit>()
                        .loadNextPageOfTransactions();
                  }
                  return false;
                },
                child: ListView.builder(
                  //controller: _scrollController,
                  itemCount: state.transactions.length + 1,
                  itemBuilder: (context, index) {
                    if (index < state.transactions.length) {
                      final txn = state.transactions[index];
                      return buildTransactionCard(context, txn);
                    } else {
                      // Show loading indicator at bottom
                      return state.isLoading
                          ? const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Center(child: CircularProgressIndicator()),
                            )
                          : const SizedBox.shrink();
                    }
                  },
                ),
              ));
        },
      ),
    );
  }
}
