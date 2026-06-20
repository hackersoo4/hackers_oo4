// lib/features/all_componenets/data/datasources/product_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:infodesk/features/all_componenets/data/models/product_model.dart';
import 'package:injectable/injectable.dart';

// ─── ABSTRACT ─────────────────────────────────────────────────────────────────
abstract interface class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

// ─── IMPL ─────────────────────────────────────────────────────────────────────
@LazySingleton(as: ProductRemoteDataSource)
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl(this._dio);
  final Dio _dio;

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await _dio.get<List<dynamic>>(
      'https://fakestoreapi.com/products',
    );
    return compute(ProductModel.parseList, response.data!);
  }
}