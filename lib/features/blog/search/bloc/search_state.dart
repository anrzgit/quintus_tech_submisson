part of 'search_bloc.dart';

@immutable
abstract class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchLoading extends SearchState {}

final class SearchFailure extends SearchState {
  final String error;
  SearchFailure({required this.error});
}

final class SearchDisplaySuccess extends SearchState {
  final List<Blog> blogs;
  SearchDisplaySuccess({required this.blogs});
}
