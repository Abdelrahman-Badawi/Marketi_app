part of 'search_cubit.dart';

abstract class SearchState  {
  const SearchState();

  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final dynamic products; 
  const SearchSuccess(this.products);

  @override
  List<Object?> get props => [products];
}

class SearchFailure extends SearchState {
  final String error;
  const SearchFailure(this.error);

  @override
  List<Object?> get props => [error];
}
