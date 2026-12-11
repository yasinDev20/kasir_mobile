import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kasir_mobile/config/routes/app_shell.dart';
import 'package:kasir_mobile/config/routes/route_paths.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/presentation/pages/product_detail_page.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/pages/transaction_detail.dart';
import 'package:kasir_mobile/features/products/presentation/pages/transaction_page.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/pages/sales_summary_page.dart';

class MyRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: RoutePaths.editProduct,
        name: RoutePaths.editProduct,
        builder: (context, state) {
          return ProductDetailPage(
            pageMode: PageMode.edit,
            product: state.extra as ProductEntity,
          );
        },
      ),

      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: RoutePaths.home,
            name: RoutePaths.home,

            builder: (BuildContext context, GoRouterState state) {
              return const TransactionPage();
            },
          ),

          GoRoute(
            path: RoutePaths.salesSummary,
            name: RoutePaths.salesSummary,
            builder: (context, state) {
              return SalesSummaryPage();
            },
            routes: [
              GoRoute(
                path: RoutePaths.transactionDetail,
                name: RoutePaths.transactionDetail,
                builder: (context, state) => TransactionDetail(
                  transaction: state.extra as TransactionEntity,
                ),
              ),
            ],
          ),

          GoRoute(
            path: RoutePaths.addProduct,
            name: RoutePaths.addProduct,
            builder: (context, state) {
              return ProductDetailPage(pageMode: PageMode.add);
            },
          ),
        ],
      ),
    ],
  );
}
