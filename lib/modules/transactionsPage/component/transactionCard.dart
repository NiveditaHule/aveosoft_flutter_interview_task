import 'package:flutter/material.dart';

import '../model/transactions_data_entity.dart';

Widget buildTransactionCard(
    BuildContext context, TransactionsDataTransactions txn) {
  IconData getIconForType(String? type) {
    switch (type?.toUpperCase()) {
      case 'FIRST_INITIAL':
        return Icons.person;
      case 'BANK':
        return Icons.account_balance;
      case 'PLUS':
        return Icons.add;
      case 'MINUS':
        return Icons.remove;
      case 'CARD':
        return Icons.credit_card;
      case 'CASH':
        return Icons.attach_money;
      case 'PRESENT':
        return Icons.card_giftcard;
      case 'CARD_BACKWARDS_ARROW':
        return Icons.undo;
      default:
        return Icons.credit_card;
    }
  }

  final bool isDebit = txn.debitCreditCode == 'D';

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: isDebit
                  ? Theme.of(context).colorScheme.error.withOpacity(0.1)
                  : Theme.of(context).primaryColor.withOpacity(0.1),
              child: Icon(
                getIconForType(txn.iconType),
                color: isDebit
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    txn.counterpartyName ??
                        txn.transactionReference ??
                        'No Reference',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    txn.transactionReference ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).hintColor,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  txn.amount?.toStringAsFixed(2) ?? "0.00",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isDebit
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  isDebit ? 'Debit' : 'Credit',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).hintColor,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
