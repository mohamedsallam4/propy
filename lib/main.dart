import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:propy/cubit/cubit/products_cubit.dart';
import 'package:propy/data/repositorys/product_repository.dart';
import 'package:propy/data/web_servies/product_web_servies.dart';
import 'package:propy/screens/home_screen.dart';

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
      home: BlocProvider(
        create: (context) => ProductsCubit(productRepository: ProductRepository(productWebServies: ProductWebServies(dio: Dio())))..getProductsResponse(),
        child: HomeScreen(),
      ),
    );
  }
}
