import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:infodesk/features/main/the_rules/data/road_signs_repository.dart';
import 'package:infodesk/features/main/the_rules/data/models/road_sign_models.dart';
import 'road_signs_state.dart';

@injectable
class RoadSignsCubit extends Cubit<RoadSignsState> {
  final RoadSignsRepository _repository;

  RoadSignsCubit(this._repository) : super(RoadSignsInitial());

  Future<void> loadRoadSigns() async {
    emit(RoadSignsLoading());
    try {
      final categories = await _repository.getRoadSigns();
      emit(RoadSignsLoaded(allCategories: categories, filteredCategories: categories));
    } catch (e) {
      emit(RoadSignsError('Maʼlumot yuklanmadi: $e'));
    }
  }

  void search(String query) {
    final currentState = state;
    if (currentState is! RoadSignsLoaded) return;

    if (query.trim().isEmpty) {
      emit(currentState.copyWith(
        filteredCategories: currentState.allCategories,
        searchQuery: '',
      ));
      return;
    }

    final lowerQuery = query.toLowerCase();
    final filtered = <RoadSignCategory>[];

    for (final category in currentState.allCategories) {
      final filteredItems = category.items.where((item) {
        return item.title.toLowerCase().contains(lowerQuery) ||
               item.name.toLowerCase().contains(lowerQuery) ||
               category.category.toLowerCase().contains(lowerQuery);
      }).toList();

      if (filteredItems.isNotEmpty) {
        filtered.add(category.copyWith(items: filteredItems));
      }
    }

    emit(currentState.copyWith(
      filteredCategories: filtered,
      searchQuery: query,
    ));
  }
}
