import 'package:flutter/material.dart';
import 'screens/shop_page.dart';

class GadgetShopApp extends StatelessWidget {
  const GadgetShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gadget Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const ShopPage(),
    );
  }
}
