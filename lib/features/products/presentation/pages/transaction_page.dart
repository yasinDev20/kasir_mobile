import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kasir_mobile/config/routes/route_paths.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/core/widgets/widgets.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/presentation/bloc/products_bloc.dart';
import 'package:kasir_mobile/features/products/presentation/widgets/product_card.dart';
import 'package:kasir_mobile/features/products/presentation/widgets/selected_product.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_item_entity.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/bloc/sales_summary_bloc.dart';
import 'package:kasir_mobile/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage>
    with TickerProviderStateMixin {
  List<ProductEntity> products = [];
  final List<TransactionItemEntity> transactionItems = [];

  // TransactionEntity? transaction;
  bool isTransactionExpanded = false;
  bool isTransactionPanelVisible = false;

  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()..addListener(_onScroll);

    context.read<ProductsBloc>().add(GetProductsEvent());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.extentAfter < 300) {
      context.read<ProductsBloc>().add(GetProductsEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<SalesSummaryBloc, SalesSummaryState>(
      listener: (context, state) {
        if (state.status == SalesSummaryStatus.failure) {
          showMySnackbar(
            context: context,
            text:
                state.failure?.message(AppLocalizations.of(context)!) ??
                'Error',
            color: SnackbarColor.erorr,
          );
        }
        if (state.status == SalesSummaryStatus.addTransaction) {
          showMySnackbar(
            context: context,
            text: 'Transaksi berhasil',
            color: SnackbarColor.success,
          );
        }
      },
      child: Column(
        spacing: 8,
        children: [
          // Transaction panel
          if (transactionItems.isNotEmpty)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              reverseDuration: const Duration(milliseconds: 250),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.15),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: isTransactionPanelVisible
                  ? buildTransactionPanel(theme)
                  : const SizedBox.shrink(
                      key: ValueKey('empty_transaction_panel'),
                    ),
            ),
          // Products grid or transaction
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              reverseDuration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SizeTransition(
                    sizeFactor: animation,
                    alignment: Alignment.topCenter,
                    child: child,
                  ),
                );
              },
              child: isTransactionExpanded
                  ? _buildTransactionDetail(key: const ValueKey('transaction'))
                  : _buildProductGrid(key: const ValueKey('products')),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTransactionPanel(ThemeData theme) {
    final totalProduct = transactionItems
        .map((item) => item.productId)
        .toSet()
        .length;

    final totalPrice = transactionItems.fold<int>(
      0,
      (total, item) => total + (item.price * item.quantity),
    );

    return Container(
      key: const ValueKey('transaction_panel'),
      padding: const EdgeInsets.all(16),
      color: theme.colorScheme.surfaceContainerHighest,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo + info
          Row(
            spacing: 14,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: theme.colorScheme.primary),
                ),
                child: SvgPicture.asset('assets/icons/LuClipboardList.svg'),
              ),
              Column(
                spacing: 8,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lihat Transaksi (${transactionItems.length} item)',
                    style: theme.textTheme.bodyMedium,
                  ),
                  Text(
                    '$totalProduct jenis produk',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(
                    CurrencyFormatter.rupiah(totalPrice),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),

          // Dropdown button
          IconButton.filledTonal(
            icon: AnimatedRotation(
              turns: isTransactionExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              child: const Icon(Icons.arrow_drop_down),
            ),
            onPressed: () {
              setState(() {
                isTransactionExpanded = !isTransactionExpanded;
              });
            },
          ),
        ],
      ),
    );
  }

  // Transaction detail
  Widget _buildTransactionDetail({required Key key}) {
    return ListView.separated(
      key: key,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: transactionItems.length + 1,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == transactionItems.length) {
          return Align(
            alignment: Alignment.centerRight,
            child:
                // finish transaction button
                FilledButton(
                  onPressed: () {
                    final transactionId = Uuid().v7();
                    final newTransactionItems = transactionItems
                        .map((e) => e.copyWith(transactionId: transactionId))
                        .toList();
                    final transaction = TransactionEntity(
                      id: transactionId,
                      status: TransactionStatus.completed,
                      transactionItems: newTransactionItems,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );
                    context.read<SalesSummaryBloc>().add(
                      AddTransactionEvent(transaction),
                    );

                    setState(() {
                      isTransactionExpanded = false;
                      transactionItems.clear();
                    });
                  },
                  child: const Text('Selesai'),
                ),
          );
        }

        return SelectedProduct(
          transactionItem: transactionItems[index],
          onEdit: (newItem) {
            setState(() {
              final itemIndex = transactionItems.indexWhere(
                (element) => element.id == newItem.id,
              );

              if (itemIndex != -1) {
                transactionItems[itemIndex] = newItem;
              }
              context.pop();
            });
          },
          onDelete: (transactionItemId) {
            setState(() {
              transactionItems.removeWhere(
                (element) => element.id == transactionItemId,
              );

              if (transactionItems.isEmpty) {
                isTransactionExpanded = false;
              }
            });
          },
        );
      },
    );
  }

  // Product grid
  Widget _buildProductGrid({required Key key}) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        if (state.status == ProductsStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.products.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Produk belum ditambahkan'),

                TextButton(
                  onPressed: () => context.pushNamed(RoutePaths.addProduct),
                  child: Text('Tambah produk'),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          controller: _scrollController,
          key: key,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 250,
          ),
          itemCount:
              state.products.length +
              (state.status == ProductsStatus.loading ? 1 : 0),
          itemBuilder: (context, index) {
            if (index >= state.products.length) {
              return const Center(child: CircularProgressIndicator());
            }

            final product = state.products[index];
            return ProductCard(
              product: product,
              onAdd: (item) {
                setState(() {
                  if (transactionItems.any(
                    (element) => element.productId == item.productId,
                  )) {
                    showMySnackbar(
                      context: context,
                      text: 'Sudah ditambahkan',
                      color: SnackbarColor.erorr,
                    );
                    return;
                  }

                  transactionItems.add(item);

                  isTransactionPanelVisible = true;
                });
              },
            );
          },
        );
      },
    );
  }

}
