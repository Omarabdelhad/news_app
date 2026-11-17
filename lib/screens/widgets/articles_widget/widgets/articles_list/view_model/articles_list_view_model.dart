import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/data/models/articles/article.dart';
import 'package:news_app/repository/articles_repo.dart';
@injectable
class ArticlesListViewModel extends Cubit<ArticlesListStates> {
  ArticlesListViewModel(this.articlesRepo) : super(LoadingState());
  ArticlesRepo articlesRepo;
  getArticlesList(String sourceId) async {
    try {
      var response = await articlesRepo.FetchArticles(sourceId);
      if (response.status == 'error') {
        emit(ErrorState(response.message!));
      } else {
        emit(SuccessState(response.articles ?? []));
      }
    } catch (e) {
      emit(ErrorState('No Internet Connection'));
    }
  }
}

sealed class ArticlesListStates {}

class LoadingState extends ArticlesListStates {}

class SuccessState extends ArticlesListStates {
  List<Article> articlesList;
  SuccessState(this.articlesList);
}

class ErrorState extends ArticlesListStates {
  String errorMassage;
  ErrorState(this.errorMassage);
}
