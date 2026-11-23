import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kasir_mobile/config/routes/route_paths.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';

class ProductCard extends StatelessWidget {
  final ProductEntity product;
  final void Function(ProductEntity product) onAdd;

  const new({super.key, required this.product, required this.onAdd});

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
                          context.push(RoutePaths.editProduct, extra: product);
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
                        product.name,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),

                    //Textfield
                    TextField(
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),

                    SizedBox(height: 16),
                    //Add Button
                    FilledButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah produk'),
                      onPressed: () {
                        onAdd(product);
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
            //image
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8),
              child: Image.file(File(product.imagePath!)),
            ),

            //detail
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    product.name,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  Row(
                    spacing: 10,
                    children: [
                      SvgPicture.asset('assets/icons/PiMoneyWavy.svg'),
                      Flexible(
                        child: Text(
                          CurrencyFormatter.rupiah(product.price),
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
                          product.notes,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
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
