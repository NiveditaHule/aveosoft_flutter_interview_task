import 'package:flutter/material.dart';
import '../model/payees_data_entity.dart';

class PayeeCard extends StatelessWidget {
  final PayeesDataPayees payee;

  const PayeeCard({super.key, required this.payee});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _buildAvatar(theme),
              const SizedBox(width: 12),
              _buildDetails(theme),
            ],
          ),
        ),
      ),
    );
  }

  /// Avatar with first letter
  Widget _buildAvatar(ThemeData theme) {
    return CircleAvatar(
      backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
      child: Text(
        (payee.name?.isNotEmpty ?? false) ? payee.name![0].toUpperCase() : "?",
        style: TextStyle(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Name + account info + reference
  Widget _buildDetails(ThemeData theme) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name
          Text(
            payee.name ?? 'Unknown',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),

          // Account
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'A/C: ${payee.accountNumber ?? "N/A"}',
                style: TextStyle(
                  fontSize: 14,
                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                ),
              ),
              Flexible(
                child: Text(
                  payee.reference ?? '-',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          // Sort code
          if (payee.sortCode != null)
            Text(
              'Sort Code: ${payee.sortCode}',
              style: TextStyle(
                fontSize: 12,
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
              ),
            ),
        ],
      ),
    );
  }
}
