import 'package:flutter/material.dart';
import 'package:flutter_food_delivery_app/main_screen.dart';
import 'package:flutter_food_delivery_app/pages/product_details_screen.dart';
import 'package:flutter_food_delivery_app/utils/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Delivery App',
      theme: ThemeData(
        primarySwatch: AppColors.primarySwatch,
        primaryColor: AppColors.primary,
        fontFamily: 'SF Pro Display',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
        ),
      ),
      home: MainScreen(),
      routes: {'/product': (context) => const ProductDetailsScreen()},
    );
  }
}
