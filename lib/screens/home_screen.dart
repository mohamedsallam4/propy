import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:propy/cubit/cubit/products_cubit.dart';
import 'package:propy/networking/local_status_code.dart';
import 'package:propy/widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.amber),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ProductsLoaded) {
            return Padding(
              padding: const EdgeInsets.only(top: 15, left: 9, right: 9),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 250,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: state.products.length,
                itemBuilder: (BuildContext context, int index) {
                  return ProductCard(product: state.products[index]);
                },
              ),
            );
          } 
          
          // else if (state is ProductsError) {
          //   return Center(child: Text("Error is ${state.errorModel.message}"));
          // } 
          
          
          else if (state is ProductsError) {
            return RefreshIndicator(
              onRefresh: () {
                context.read<ProductsCubit>().getProductsResponse();
                return Future.value();
              },
              child: ListView(
                           
              
                children: [
                  Icon(state.errorModel.icon, size: 100, color: Colors.red),
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      state.errorModel.message,
                      style: TextStyle(fontSize: 25),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Visibility(
                    
                    visible: state.errorModel.statusCode == LocalStatusCode.connectionError,
                    child: TextButton(onPressed: (){}, child:Text("Try Again") ))
                ],
              ),
            );
          } else {
            return Container();
          } 
        },
      ),
    );
  }
}
