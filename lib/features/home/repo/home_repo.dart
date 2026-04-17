import 'package:bookstore/features/home/data/models/slider_model.dart';
import 'package:bookstore/core/networking/dio_helper.dart';

import '../data/models/best_seller_response.dart';

class HomeRepo {
  static Future<ApiResponse?> getSlider() async {
    try {
      final response = await DioHelper.dio!.get('sliders');
      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

   static getBestSeller() async {
     try{
       final response = await DioHelper.dio?.get('products-bestseller');
       if(response?.statusCode == 200){
     BestSellerResponse data= BestSellerResponse.fromJson(response?.data);
         return data;
       }else{
         return null;
       }
     }catch(e){
       return null;
     }





   }









}
