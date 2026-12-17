import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/movie_repository.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final MovieRepository _repo;
  String _lastQuery = '';

  SearchCubit(this._repo) : super(SearchInitial());

  Future<void> search(String query) async {
    final q = query.trim();
    if (q.isEmpty) {
      emit(SearchInitial());
      return;
    }
    if (q == _lastQuery && state is SearchLoaded) return;
    _lastQuery = q;

    emit(SearchLoading());
    final (movies, failure) = await _repo.searchMovies(q, page: 1);
    if (failure != null) {
      emit(SearchError(failure.message));
      return;
    }
    emit(SearchLoaded(movies: movies ?? [], query: q));
  }

  void clear() {
    _lastQuery = '';
    emit(SearchInitial());
  }
}
