import 'package:equatable/equatable.dart';
import 'package:infodesk/features/main/the_rules/data/models/road_sign_models.dart';

abstract class RoadSignsState extends Equatable {
  const RoadSignsState();
  
  @override
  List<Object?> get props => [];
}

class RoadSignsInitial extends RoadSignsState {}

class RoadSignsLoading extends RoadSignsState {}

class RoadSignsLoaded extends RoadSignsState {
  final List<RoadSignCategory> allCategories;
  final List<RoadSignCategory> filteredCategories;
  final String searchQuery;

  const RoadSignsLoaded({
    required this.allCategories,
    required this.filteredCategories,
    this.searchQuery = '',
  });

  RoadSignsLoaded copyWith({
    List<RoadSignCategory>? allCategories,
    List<RoadSignCategory>? filteredCategories,
    String? searchQuery,
  }) {
    return RoadSignsLoaded(
      allCategories: allCategories ?? this.allCategories,
      filteredCategories: filteredCategories ?? this.filteredCategories,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [allCategories, filteredCategories, searchQuery];
}

class RoadSignsError extends RoadSignsState {
  final String message;

  const RoadSignsError(this.message);

  @override
  List<Object?> get props => [message];
}
