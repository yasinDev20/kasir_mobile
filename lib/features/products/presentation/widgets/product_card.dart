import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kasir_mobile/config/routes/route_paths.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_item_entity.dart';
import 'package:uuid/uuid.dart';

class ProductCard extends StatefulWidget {
  final ProductEntity product;
  final void Function(TransactionItemEntity transactionItem) onAdd;

  const new({super.key, required this.product, required this.onAdd});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final TextEditingController quantityController = TextEditingController(
    text: '1',
  );
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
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
                    //Edit
                    Align(
                      alignment: AlignmentGeometry.topEnd,
                      child: IconButton.filledTonal(
                        onPressed: () {
                          context.pop();
                          context.push(
                            RoutePaths.editProduct,
                            extra: widget.product,
                          );
                        },
                        icon: Icon(Icons.edit),
                      ),
                    ),
                    //Product name
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.product.name,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),

                    //Textfield
                    TextField(
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      controller: quantityController,
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),

                    SizedBox(height: 16),
                    //Add Button
                    FilledButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Masukkan produk'),
                      onPressed: () {
                        final transactionItem = TransactionItemEntity(
                          id: Uuid().v7(),
                          productId: widget.product.id!,
                          productName: widget.product.name,
                          quantity: int.parse(quantityController.text),
                          price: widget.product.price,
                          createdAt: DateTime.now(),
                          updatedAt: DateTime.now(),
                        );
                        widget.onAdd(transactionItem);
                        context.pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Ink(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          spacing: 12,
          children: [
            // image
            Flexible(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(widget.product.imagePath!),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
            //detail
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(
                      widget.product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    Row(
                      spacing: 10,
                      children: [
                        SvgPicture.asset('assets/icons/PiMoneyWavy.svg'),
                        Flexible(
                          child: Text(
                            CurrencyFormatter.rupiah(widget.product.price),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      spacing: 10,
                      children: [
                        SvgPicture.asset('assets/icons/SlBookOpen.svg'),
                        Flexible(
                          child: Text(
                            widget.product.notes,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
