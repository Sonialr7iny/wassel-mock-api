import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/dependency_injection/di.dart';
import 'core/navigation/app_router.dart';
import 'core/navigation/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupConfigurations();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      title: 'Order Tracker App',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.orders,
      onGenerateRoute: AppRouter.generateRoute,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.orange.shade800),
      ),
    );
  }
}
