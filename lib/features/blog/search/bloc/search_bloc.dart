import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/features/blog/repo/blog_repo.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final BlogRepo _blogRepo;

  SearchBloc({required BlogRepo blogRepo})
    : _blogRepo = blogRepo,
      super(SearchInitial()) {
    on<SearchBlogsEvent>(_onSearchBlogs);
  }

  void _onSearchBlogs(SearchBlogsEvent event, Emitter<SearchState> emit) {
    if (event.query.isEmpty) {
      emit(SearchDisplaySuccess(blogs: []));
      return;
    }
    emit(SearchLoading());
    try {
      final blogs = _blogRepo.searchBlogs(query: event.query);
      emit(SearchDisplaySuccess(blogs: blogs));
    } catch (e) {
      emit(SearchFailure(error: e.toString()));
    }
  }
}
