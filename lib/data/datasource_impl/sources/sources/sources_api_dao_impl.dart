import 'package:injectable/injectable.dart';
import 'package:news_app/core/remote/network/api_manager.dart';
import 'package:news_app/data/datasource/sources_dao.dart';
import 'package:news_app/data/models/sources/source_response.dart';
@Injectable(as: SourcesDao )
class SourcesApiDaoImpl implements SourcesDao {
  ApiManager apiManager;
  SourcesApiDaoImpl(this.apiManager); //constructor injection
  @override
  Future<SourceResponse> FetchSources(String categoryId) async {
    var response = await apiManager.getSources(categoryId);
    return response;
  }
}
