import 'package:flutter/material.dart';
import 'package:kasir_mobile/features/products/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/presentation/widgets/selected_product.dart';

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
          alignment: Alignment.bottomRight,
          children: [
            //Transaction
            ListView.separated(
              itemCount: widget.transaction.transactionItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final transactionItem =
                    widget.transaction.transactionItems[index];
                return SelectedProduct(
                  transactionItem: transactionItem,
                  onEdit: (newItem) {
                    // setState(() {
                    //   final index = transactionItems.indexWhere(
                    //     (element) => element.id == newItem.id,
                    //   );

                    //   if (index != -1) {
                    //     transactionItems[index] = newItem;
                    //   }
                    // });
                  },
                  onDelete: (transactionItemId) {
                    setState(() {
                      widget.transaction.transactionItems.removeWhere(
                        (element) => element.id == transactionItemId,
                      );
                    });
                  },
                );
              },
            ),
            //Total
            Container(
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
                    'Harga : Rp. 90.000',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Item : 25',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Diskon : 10%',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Produk : 5 jenis',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
