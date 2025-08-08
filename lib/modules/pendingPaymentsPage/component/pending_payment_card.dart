import 'package:flutter/material.dart';

import '../model/pending_payment_data_entity.dart';

class PendingPaymentCard extends StatelessWidget {
  final PendingPaymentDataPayments payment;

  const PendingPaymentCard({super.key, required this.payment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIcon(context),
              const SizedBox(width: 12),
              _buildDetails(context),
              _buildStartDate(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the circular icon avatar
  Widget _buildIcon(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.payment, color: Theme.of(context).colorScheme.primary),
    );
  }

  /// Builds the payment title, amount, and frequency
  Widget _buildDetails(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            payment.reference ?? 'No Reference',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Amount: ₹${payment.amount?.toStringAsFixed(2) ?? '0.00'}',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          if (payment.schedule?.frequency != null)
            Text(
              'Frequency: ${payment.schedule?.frequency}',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant
                    .withOpacity(0.8),
              ),
            ),
        ],
      ),
    );
  }

  /// Builds the start date column
  Widget _buildStartDate(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'Start Date',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          payment.schedule?.startDate ?? '-',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
