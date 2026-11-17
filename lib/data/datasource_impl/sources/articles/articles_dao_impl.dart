import 'package:news_app/core/remote/network/api_manager.dart';
import 'package:news_app/data/datasource/articles_dao.dart';
import 'package:news_app/data/models/articles/articleResponse.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ArticlesDao)
class ArticlesDaoImpl implements ArticlesDao {
  ApiManager apiManager;
  ArticlesDaoImpl(this.apiManager);
  @override
  Future<ArticlesResponse> FetchArticles(String sourceId) {
    return apiManager.getArticles(sourceId);
    
  }

  @override
  Future<ArticlesResponse> searchArticles(String query) {
   return apiManager.searchArticles(query);  }
}
