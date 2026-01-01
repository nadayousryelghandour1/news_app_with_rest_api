part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeSuccess extends HomeState {
  final List<ArticleMode> articles;
  HomeSuccess({required this.articles});
}
class HomeFailure extends HomeState {
  final String msg;
  HomeFailure(this.msg);
}
class SearchLoading extends HomeState {}
class SearchSuccess extends HomeState {
  final List<ArticleMode> articles;
  SearchSuccess({required this.articles});
}
class SearchFailure extends HomeState {
  final String msg;
  SearchFailure(this.msg);
}

