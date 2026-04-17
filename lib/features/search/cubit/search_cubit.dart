import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../home/data/models/best_seller_response.dart';
import '../data/search_repo.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  search(String text)async{
    emit(SearchLoadingState());
    final response=await SearchRepo.Search(text: text);
    if(response!=null){
      emit(SearchSuccessState(response.data?.products??[]));
    }else{
      emit(SearchErrorState());
    }

  }


}
