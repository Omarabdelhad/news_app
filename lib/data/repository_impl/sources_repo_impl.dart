import 'package:injectable/injectable.dart';
import 'package:news_app/data/datasource/sources_dao.dart';
import 'package:news_app/data/models/sources/source_response.dart';
import 'package:news_app/repository/source_repo.dart';
@Injectable(as: SourceRepo )
class SourcesRepoImpl implements SourceRepo {
  SourcesDao sourcesDao;
  SourcesRepoImpl(this.sourcesDao);
  @override
  Future<SourceResponse> FetchSources(String categoryId) {
    return sourcesDao.FetchSources(categoryId);
  }
}
