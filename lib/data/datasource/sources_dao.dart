import 'package:news_app/data/models/sources/source_response.dart';

abstract interface class SourcesDao {
 Future<SourceResponse> FetchSources(String categoryId);
}
