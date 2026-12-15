import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/presentation/widgets/selected_product.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/bloc/sales_summary_bloc.dart';

class TransactionDetail extends StatefulWidget {
  final TransactionEntity transaction;
  const new({super.key, required this.transaction});

  @override
  State<TransactionDetail> createState() => _TransactionDetailState();
}

class _TransactionDetailState extends State<TransactionDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail transaksi')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            //Transaction
            Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    itemCount: widget.transaction.transactionItems.length + 1,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index == widget.transaction.transactionItems.length) {
                        return
                        //Total
                        Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              spacing: 12,
                              children: [
                                Text(
                                  'Harga : ${CurrencyFormatter.rupiah(widget.transaction.totalPrice)}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  'Item : ${widget.transaction.totalQuantity}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  'Diskon : 10%',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  'Produk : ${widget.transaction.transactionItems.length} jenis',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      final transactionItem =
                          widget.transaction.transactionItems[index];
                      return SelectedProduct(transactionItem: transactionItem);
                    },
                  ),
                ),
              ],
            ),

            if (widget.transaction.status == TransactionStatus.completed)
              FilledButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.red),
                ),
                child: Text('Batalkan transaksi'),
                onPressed: () async {
                  final result = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Hapus transaksi?'),
                        content: const Text(
                          'Apakah kamu yakin ingin menghapus transaksi ini?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => context.pop(false),
                            child: const Text('Batal'),
                          ),
                          FilledButton(
                            child: const Text('Hapus'),
                            onPressed: () => context.pop(true),
                          ),
                        ],
                      );
                    },
                  );

                  if (result == true && context.mounted) {
                    context.pop();
                    context.read<SalesSummaryBloc>().add(
                      CancelTransactionEvent(
                        transactionId: widget.transaction.id,
                      ),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}
