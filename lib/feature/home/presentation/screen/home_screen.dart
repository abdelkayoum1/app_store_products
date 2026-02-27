import 'package:appstore/feature/home/presentation/cubit/cubit/product_cubit_cubit.dart';
import 'package:appstore/feature/home/presentation/screen/widget/product_item.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) {
          final cubit = ProductCubitCubit(Dio());
          cubit.getproduct();
          return cubit;
        },
        child: BlocBuilder<ProductCubitCubit, ProductCubitState>(
          builder: (context, state) {
            if (state is ProductCubitfailure) {
              return Text(state.error);
            } else if (state is ProductCubitsucces) {
              return Scaffold(
                body: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Expanded(
                        child: GridView.builder(
                          itemCount: state.products.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 15,
                                crossAxisSpacing: 10,
                                mainAxisExtent: 350,
                              ),
                          itemBuilder: (context, index) {
                            return ProductItem(
                              description: state.products[index].description,
                              image: state.products[index].image,
                              title: state.products[index].title,
                              price: '\$${state.products[index].price}',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
