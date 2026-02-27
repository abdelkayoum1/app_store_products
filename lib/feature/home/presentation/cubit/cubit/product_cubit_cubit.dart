import 'package:appstore/feature/home/data/model/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'product_cubit_state.dart';

class ProductCubitCubit extends Cubit<ProductCubitState> {
  final Dio dio;
  ProductCubitCubit(this.dio) : super(ProductCubitInitial());

  Future<void> getproduct() async {
    try {
      emit(ProductCubitloading());
      var response = await dio.get('https://dummyjson.com/products');

      if (response.statusCode == 200) {
        List<ProductModel> products = [];
        for (var product in response.data['products']) {
          products.add(ProductModel.fromJson(product));
        }
        emit(ProductCubitsucces(products: products));
      } else {
        emit(ProductCubitfailure(error: 'error'));
      }
    } catch (e) {
      emit(ProductCubitfailure(error: e.toString()));
    }
  }
}
