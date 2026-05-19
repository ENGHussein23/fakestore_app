import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  Future<List<ProductModel>> getProducts() {
    return remoteDataSource.getAllProducts();
  }
}
