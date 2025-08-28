import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:marketi_app/features/search/data/repo/search_repo.dart';

part 'search_state.dart';
class SearchCubit extends Cubit<SearchState> {
  final SearchRepo searchRepo;
  SearchCubit(this.searchRepo) : super(SearchInitial());

  Future<void> searchProducts(String keyword) async {
    emit(SearchLoading());
    final result = await searchRepo.searchProducts(keyword: keyword);

    result.fold(
      (failure) => emit(SearchFailure(failure)),
      (products) => emit(SearchSuccess(products)), 
    );
  }
}

