import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  Future<List<ProductModel>> getAllProducts() async {
    final response = await dio.get('/products');

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}
