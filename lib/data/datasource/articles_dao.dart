import 'package:news_app/data/models/articles/articleResponse.dart';

abstract interface class ArticlesDao {
  Future<ArticlesResponse> FetchArticles(String sourceId);
  Future<ArticlesResponse> searchArticles(String query);
}
