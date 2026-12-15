import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kasir_mobile/core/helpers/currency_formatter.dart';
import 'package:kasir_mobile/core/widgets/widgets.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/widgets/transaction_Item.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/bloc/sales_summary_bloc.dart';
import 'package:kasir_mobile/l10n/app_localizations.dart';

class SalesSummaryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SalesSummaryPage> createState() => _SalesSummaryPageState();
}

class _SalesSummaryPageState extends State<SalesSummaryPage> {
  String selectedRange = 'Hari ini';
  @override
  void initState() {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, now.day);
    final endDate = startDate.add(const Duration(days: 1));

    context.read<SalesSummaryBloc>().add(
      GetTransactionsEvent(startDate: startDate, endDate: endDate),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SalesSummaryBloc, SalesSummaryState>(
      listener: (context, state) {
        if (state.status == SalesSummaryStatus.failure) {
          showMySnackbar(
            context: context,
            text: state.failure!.message(AppLocalizations.of(context)!),
            color: SnackbarColor.erorr,
          );
        }
        if (state.status == SalesSummaryStatus.cancelTransaction) {
          showMySnackbar(
            context: context,
            text: 'Berhasil membatalkan transaksi',
            color: SnackbarColor.success,
          );
        }
      },
      builder: (context, state) {
        final transactions = state.transactions;
        final totalTransaction = state.transactions
            .where((element) => element.status != TransactionStatus.cancelled)
            .length
            .toString();
        final totalSales = transactions
            .where((element) => element.status != TransactionStatus.cancelled)
            .fold(
              0,
              (previousValue, element) => previousValue + element.totalPrice,
            );

        final totalProduct = transactions
            .where((element) => element.status != TransactionStatus.cancelled)
            .fold(
              0,
              (previousValue, element) => previousValue + element.totalQuantity,
            );
        return Column(
          spacing: 24,
          children: [
            //title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rangkuman',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        'Ringkasan penjualan',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 16),
                      Row(
                        spacing: 4,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(size: 12, Icons.calendar_today),
                          Text(
                            selectedRange,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton.filled(
                    icon: Icon(Icons.calendar_month),
                    onPressed: () {
                      final now = DateTime.now();
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                title: Text('Hari ini'),
                                onTap: () {
                                  final startDate = DateTime(
                                    now.year,
                                    now.month,
                                    now.day,
                                  );
                                  final endDate = startDate.add(
                                    const Duration(days: 1),
                                  );
                                  context.read<SalesSummaryBloc>().add(
                                    GetTransactionsEvent(
                                      startDate: startDate,
                                      endDate: endDate,
                                    ),
                                  );

                                  selectedRange = 'Hari ini';
                                },
                              ),
                              ListTile(
                                title: Text('Minggu ini'),
                                onTap: () {
                                  final startDate = DateTime(
                                    now.year,
                                    now.month,
                                    now.day,
                                  ).subtract(Duration(days: now.weekday - 1));

                                  final endDate = startDate.add(
                                    const Duration(days: 7),
                                  );

                                  context.read<SalesSummaryBloc>().add(
                                    GetTransactionsEvent(
                                      startDate: startDate,
                                      endDate: endDate,
                                    ),
                                  );

                                  selectedRange = 'Minggu ini';
                                },
                              ),
                              ListTile(
                                title: Text('Bulan ini'),
                                onTap: () {
                                  final startDate = DateTime(
                                    now.year,
                                    now.month,
                                  );
                                  final endDate = DateTime(
                                    now.year,
                                    now.month + 1,
                                  );
                                  context.read<SalesSummaryBloc>().add(
                                    GetTransactionsEvent(
                                      startDate: startDate,
                                      endDate: endDate,
                                    ),
                                  );
                                  selectedRange = 'Bulan ini';
                                },
                              ),
                              ListTile(
                                title: Text('Tahun ini'),
                                onTap: () {
                                  final startDate = DateTime(now.year);
                                  final endDate = DateTime(now.year + 1);
                                  context.read<SalesSummaryBloc>().add(
                                    GetTransactionsEvent(
                                      startDate: startDate,
                                      endDate: endDate,
                                    ),
                                  );

                                  selectedRange = 'Tahun ini';
                                },
                              ),
                              ListTile(
                                onTap: () async {
                                  final result = await showDateRangePicker(
                                    context: context,
                                    firstDate: DateTime(2020),
                                    lastDate: DateTime.now(),
                                    helpText: 'Pilih rentang tanggal',
                                    fieldStartLabelText: 'Mulai',
                                    fieldEndLabelText: 'Akhir',
                                    cancelText: 'Batal',
                                    confirmText: 'Terapkan',
                                    saveText: 'Terapkan',
                                  );

                                  if (context.mounted && result != null) {
                                    context.read<SalesSummaryBloc>().add(
                                      GetTransactionsEvent(
                                        startDate: result.start,
                                        endDate: result.end.add(
                                          Duration(days: 1),
                                        ),
                                      ),
                                    );

                                    selectedRange =
                                        '${DateFormat('d/M/y').format(result.start)} - ${DateFormat('d/M/y').format(result.end)}';
                                  }
                                },
                                title: Text('Pilih tanggal'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            //total
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total penjualan',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      CurrencyFormatter.rupiah(totalSales),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Transaksi',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              totalTransaction,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ],
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Produk terjual',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),

                            Text(
                              '$totalProduct item',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            //transaction history
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Riwayat transaksi',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),

                    SizedBox(height: 16),

                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 16),
                        itemCount: transactions.length,
                        itemBuilder: (context, index) =>
                            TransactionItem(transaction: transactions[index]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
