import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:infodesk/features/all_componenets/data/models/product_model.dart';
import 'package:infodesk/features/all_componenets/data/repositories/product_repo.dart';
import 'package:injectable/injectable.dart';

part 'product_state.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._repository) : super(const ProductInitial());
  final ProductRepository _repository;

  Future<void> fetchProducts() async {
    if (state is ProductLoading) return; // double-fetch oldini olish
    emit(const ProductLoading());
    try {
      final products = await _repository.getProducts();
      emit(ProductLoaded(products));
    } on DioException catch (e) {
      emit(ProductError(e.message ?? 'Xatolik yuz berdi'));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
