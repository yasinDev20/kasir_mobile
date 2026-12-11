import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kasir_mobile/config/routes/route_paths.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';

class TransactionItem extends StatelessWidget {
  final TransactionEntity transaction;
  const new({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(RoutePaths.transactionDetail, extra: transaction);
      },
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      transaction.id,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    Text(
                      '${DateFormat('HH:mm').format(transaction.updatedAt)} · ${transaction.totalQuantity} item',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),

                Column(
                  children: [
                    Text(
                      CurrencyFormatter.rupiah(transaction.totalPrice),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (transaction.status == TransactionStatus.completed)
                      Text(
                        'Selesai',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    if (transaction.status == TransactionStatus.cancelled)
                      Text(
                        'Dibatalkan',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
