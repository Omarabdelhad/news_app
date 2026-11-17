import 'package:injectable/injectable.dart';
import 'package:news_app/data/datasource/articles_dao.dart';
import 'package:news_app/data/models/articles/articleResponse.dart';
import 'package:news_app/repository/articles_repo.dart';
@Injectable(as: ArticlesRepo)
class ArticlesRepoImpl implements ArticlesRepo {
  ArticlesDao articlesDao;
  ArticlesRepoImpl(this.articlesDao);
  @override
  Future<ArticlesResponse> FetchArticles(String sourceId) {
    return articlesDao.FetchArticles(sourceId);
  }
   Future<ArticlesResponse> searchArticles(String query) =>
      articlesDao.searchArticles(query);
}
