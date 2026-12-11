import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_item_entity.dart';

class SelectedProduct extends StatefulWidget {
  final TransactionItemEntity transactionItem;
  final void Function(TransactionItemEntity transactionItem)? onEdit;
  final void Function(String transactionItemId)? onDelete;

  const new({
    super.key,
    required this.transactionItem,
    this.onDelete,
    this.onEdit,
  });

  @override
  State<SelectedProduct> createState() => _SelectedProductState();
}

class _SelectedProductState extends State<SelectedProduct> {
  final TextEditingController quantityController = TextEditingController();

  @override
  void initState() {
    quantityController.text = '${widget.transactionItem.quantity}';

    super.initState();
  }

  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //Text
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.transactionItem.productName,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    '${widget.transactionItem.quantity} x ${CurrencyFormatter.rupiah(widget.transactionItem.price)}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              Text(
                CurrencyFormatter.rupiah(
                  widget.transactionItem.quantity *
                      widget.transactionItem.price,
                ),
              ),
            ],
          ),
        ),
        if (widget.onEdit != null && widget.onDelete != null)
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 16,
                        children: [
                          //Product name
                          Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              widget.transactionItem.productName,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),

                          //Textfield
                          TextField(
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            controller: quantityController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),

                          SizedBox(height: 16),
                          //Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              FilledButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.red,
                                  ),
                                ),
                                child: const Text('Hapus'),
                                onPressed: () {
                                  widget.onDelete?.call(
                                    widget.transactionItem.id!,
                                  );
                                },
                              ),
                              FilledButton(
                                child: const Text('Edit'),
                                onPressed: () {
                                  final quantity = int.tryParse(
                                    quantityController.text,
                                  );

                                  if (quantity == null || quantity <= 0) {
                                    return;
                                  }

                                  final updatedItem = widget.transactionItem
                                      .copyWith(quantity: quantity);

                                  widget.onEdit?.call(updatedItem);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            icon: Icon(Icons.edit),
          ),
      ],
    );
  }
}
