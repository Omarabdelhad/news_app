import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/resources/app_constants.dart';
import 'package:news_app/data/models/articles/articleResponse.dart';
import 'package:news_app/data/models/sources/source_response.dart';
@singleton
class ApiManager {
 
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://newsapi.org'));
  Future<SourceResponse> getSources(String categoryId) async {
    var response = await dio.get(
      '/v2/top-headlines/sources',
      queryParameters: {'apikey': sources.apiKey, 'category': categoryId},
    );
    var sourceResponse = SourceResponse.fromJson(response.data);
    return sourceResponse;
  }

  Future<ArticlesResponse> getArticles(String sourceId) async {
    var response = await dio.get(
      '/v2/everything',
      queryParameters: {'apikey': sources.apiKey, 'sources': sourceId},
    );
    var articlesResponse = ArticlesResponse.fromJson(response.data);
    return articlesResponse;
  }

  Future<ArticlesResponse> searchArticles(String query) async {
    final response = await dio.get(
      '/v2/everything',
      queryParameters: {
        'apiKey': sources.apiKey,
        'q': query,
        'sortBy': 'publishedAt',
      },
    );
    return ArticlesResponse.fromJson(response.data);
  }
}
