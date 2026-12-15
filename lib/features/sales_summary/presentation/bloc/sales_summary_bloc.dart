import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/sales_summary/domain/repositories/repo.dart';

part 'sales_summary_event.dart';
part 'sales_summary_state.dart';

class SalesSummaryBloc extends Bloc<SalesSummaryEvent, SalesSummaryState> {
  final SalesSummaryRepo _salesSummaryRepo;
  SalesSummaryBloc({required this._salesSummaryRepo})
    : super(SalesSummaryState()) {
    on<AddTransactionEvent>((event, emit) async {
      emit(state.copyWith(status: SalesSummaryStatus.loading));

      final result = await _salesSummaryRepo.addTransaction(event.transaction);

      result.fold(
        (l) => emit(
          state.copyWith(status: SalesSummaryStatus.failure, failure: l),
        ),
        (r) => emit(state.copyWith(status: SalesSummaryStatus.addTransaction)),
      );
    });

    on<CancelTransactionEvent>((event, emit) async {
      emit(state.copyWith(status: SalesSummaryStatus.loading));

      final result = await _salesSummaryRepo.cancelTransaction(
        event.transactionId,
      );

      result.fold(
        (l) => emit(
          state.copyWith(status: SalesSummaryStatus.failure, failure: l),
        ),
        (r) {
          final now = DateTime.now();
          final startDate = DateTime(now.year, now.month, now.day);
          final endDate = startDate.add(const Duration(days: 1));

          emit(state.copyWith(status: SalesSummaryStatus.cancelTransaction));
          add(GetTransactionsEvent(startDate: startDate, endDate: endDate));
        },
      );
    });

    on<GetTransactionsEvent>((event, emit) async {
      emit(state.copyWith(status: SalesSummaryStatus.loading));

      final result = await _salesSummaryRepo.getTransactions(
        startDate: event.startDate,
        endDate: event.endDate,
      );

      result.fold(
        (l) => emit(
          state.copyWith(status: SalesSummaryStatus.failure, failure: l),
        ),
        (r) => emit(
          state.copyWith(
            status: SalesSummaryStatus.getTransactions,
            transactions: r,
          ),
        ),
      );
    });
  }
}
