


   import 'package:bookstore/core/networking/api_constans.dart';
import 'package:bookstore/core/networking/dio_helper.dart';
import 'package:bookstore/features/home/data/models/best_seller_response.dart';

class SearchRepo {

static Future<BestSellerResponse?>? Search({required String text})async{
     try{
        final response=await DioHelper.dio?.get(ApiConstans.search,
            queryParameters: {
              'name':text
            }
        );
          if(response?.statusCode==200){
            BestSellerResponse data=BestSellerResponse.fromJson(response?.data);
            return data;

          }else{
            return null;
          }

     }catch(e){
       return null;
     }






  }



   }