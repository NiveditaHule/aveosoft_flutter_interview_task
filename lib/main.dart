import 'package:aveosoft_test/di/ab_injector.dart';
import 'package:aveosoft_test/modules/accountHomePage/account_home_page.dart';
import 'package:aveosoft_test/theme/theme.dart';
import 'package:aveosoft_test/utils/services/offlineModeBootstrap/offline_mode_bootstrapper.dart';
import 'package:flutter/material.dart';

final offlineMode = OfflineModeBootstrapper();

void main() async {
  await ABInjector.I.bootstrap();

  await offlineMode.call();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aveosoft Test',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AccountHomePage(),
    );
  }
}
