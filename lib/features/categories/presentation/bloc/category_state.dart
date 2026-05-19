import 'package:equatable/equatable.dart';

abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object?> get props => [];
}

class CategoryInitial extends CategoryState {
  final String selectedCategory = 'all';
}

class CategoryChanged extends CategoryState {
  final String selectedCategory;

  const CategoryChanged(this.selectedCategory);

  @override
  List<Object?> get props => [selectedCategory];
}
