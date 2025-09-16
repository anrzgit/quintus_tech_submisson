part of 'search_bloc.dart';

@immutable
abstract class SearchEvent {}

class SearchBlogsEvent extends SearchEvent {
  final String query;
  SearchBlogsEvent({required this.query});
}
