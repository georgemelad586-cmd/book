import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../data/models/best_seller_response.dart';
import '../data/models/slider_model.dart';
import '../repo/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

   Future<void>   getSlider() async {
    emit(SliderLoadingState());
    final response = await HomeRepo.getSlider();
    if (response != null) {
      emit(SliderSuccessState(response.data?.sliders??[]));
    } else {
      emit(SliderErrorState());
    }
  }

 Future<void> getBestSeller() async {
    emit(SliderLoadingState());
      final response = await HomeRepo.getBestSeller();
       if(response != null){
         emit(BestSellerSuccessState(response.data?.products??[]));
       }else{
         emit(BestSellerErrorState());
       }
       {

       }


  }






}
