import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/core/utils/size_helper.dart';
import 'package:e_commerse/views/splash/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('cart');
  await Hive.openBox('categories');
  await Hive.openBox('products');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Ecommerce',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        builder: (BuildContext context, Widget? child) {
          final data = MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.0),
          );
          sizeHelper = SizeHelper(
            kHeight: data.size.height,
            kWidth: data.size.width,
            kTextScaler: data.textScaler,
          );

          return MediaQuery(data: data, child: child!);
        },
        home: SplashScreen());
  }
}
