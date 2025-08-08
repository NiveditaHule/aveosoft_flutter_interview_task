import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api.dart';
import '../../component/no_record_found.dart';
import '../../di/ab_injector.dart';
import 'component/payeesCard.dart';
import 'cubit/payees_cubit.dart';
import 'cubit/payees_state.dart';

class PayeesPage extends StatelessWidget {
  const PayeesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PayeesCubit(ABInjector.I<Api>())..loadInitialPayees(),
      child: const PayeesView(),
    );
  }
}

class PayeesView extends StatelessWidget {
  const PayeesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payees')),
      body: BlocBuilder<PayeesCubit, PayeesState>(
        builder: (context, state) {
          if (state.isLoading && state.payees.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.hasError && state.payees.isEmpty) {
            return NoRecordFound();
          }

          return RefreshIndicator(
              onRefresh: () => context.read<PayeesCubit>().refreshPayees(),
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo.metrics.pixels >=
                      scrollInfo.metrics.maxScrollExtent - 200) {
                    context.read<PayeesCubit>().loadNextPage();
                  }
                  return false;
                },
                child: ListView.builder(
                  itemCount: state.payees.length,
                  itemBuilder: (context, index) {
                    final payee = state.payees[index];

                    return PayeeCard(payee: payee);
                  },
                ),
              ));
        },
      ),
    );
  }
}
