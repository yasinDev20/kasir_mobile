import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kasir_mobile/config/di/injection.dart';
import 'package:kasir_mobile/config/routes/routes.dart';
import 'package:kasir_mobile/config/theme/theme.dart';
import 'package:kasir_mobile/core/bloc/app_bloc_observer.dart';
import 'package:kasir_mobile/features/products/presentation/bloc/products_bloc.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/bloc/sales_summary_bloc.dart';
import 'package:kasir_mobile/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kDebugMode) {
    Bloc.observer = AppBlocObserver();
  }

  await injectionInit();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  static final _materialTheme = MaterialTheme(Typography.material2021().black);

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ProductsBloc>()),
        BlocProvider(create: (context) => sl<SalesSummaryBloc>()),
      ],
      child: MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        theme: _materialTheme.light(),
        darkTheme: _materialTheme.dark(),
        themeMode: ThemeMode.system,
        routerConfig: MyRouter.router,
        builder: (context, child) => child!,
      ),
    );
  }
}
