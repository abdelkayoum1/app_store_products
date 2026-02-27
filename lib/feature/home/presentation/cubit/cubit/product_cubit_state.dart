part of 'product_cubit_cubit.dart';

@immutable
sealed class ProductCubitState {}

final class ProductCubitInitial extends ProductCubitState {}

final class ProductCubitloading extends ProductCubitState {}

final class ProductCubitsucces extends ProductCubitState {
  List<ProductModel> products = [];
  ProductCubitsucces({required this.products});
}

final class ProductCubitfailure extends ProductCubitState {
  final String error;

  ProductCubitfailure({required this.error});
}
