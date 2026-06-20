// ─── 2. REPOSITORY ────────────────────────────────────────────────────────────
import 'package:infodesk/features/all_componenets/data/models/product_model.dart';
import 'package:infodesk/features/all_componenets/data/repositories/product_data_source.dart';
import 'package:injectable/injectable.dart';

abstract interface class ProductRepository {
  Future<List<ProductModel>> getProducts();
}

@LazySingleton(as: ProductRepository) // ← shu annotatsiya
class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._dataSource);
  final ProductRemoteDataSource _dataSource;

  @override
  Future<List<ProductModel>> getProducts() => _dataSource.getProducts();
}