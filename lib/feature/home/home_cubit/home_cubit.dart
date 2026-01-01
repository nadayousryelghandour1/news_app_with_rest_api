import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:news_app/core/resources/constans.dart';
import 'package:news_app/feature/model/article_mode.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final dio = Dio();

  Future<void> gerHeadlinesData() async {
    emit(HomeLoading());
    try {
      final Response response = await dio.get(
        '${Constans.baseURL}/${Constans.topHeadlines}',
        queryParameters: {'country': 'us', 'apiKey': Constans.apiKey},
      );

      final articles = response.data['articles'] as List;
      final data = articles
          .map((atricle) => ArticleMode.fromJson(atricle))
          .toList();
      emit(HomeSuccess(articles: data));
    } on DioException catch (e) {
      emit(HomeFailure(e.message ?? ""));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }

  Future<void> getSearchResuts(String query) async {
    emit(SearchLoading());
    try {
      final Response response = await dio.get(
        '${Constans.baseURL}/${Constans.everything}',
        queryParameters: {'q': query, 'apiKey': Constans.apiKey},
      );
      final results = response.data['articles'] as List;
      final data = results.map((art) => ArticleMode.fromJson(art)).toList();
      emit(SearchSuccess(articles: data));
    } on DioException catch (e) {
      emit(SearchFailure(e.message ?? ""));
    } catch (e) {
      emit(SearchFailure(e.toString()));
    }
  }
}
