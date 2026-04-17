


   import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/thems/app_colors.dart';
import '../../../core/widgets/custom_network_image.dart';
import '../data/models/best_seller_response.dart';

class ProductItem extends StatelessWidget {
  final Product? product;
     const ProductItem({super.key, this.product});

     @override
     Widget build(BuildContext context) {
       return Container(
         padding: EdgeInsets.all(12.r),
           decoration: BoxDecoration(
             color:AppColors.productItemColor,
             borderRadius: BorderRadius.circular(12.r),

           ),
         child: Column(

           children: [
             ClipRRect(
               borderRadius: BorderRadius.circular(12.r),
               child: FittedBox(
                 fit: BoxFit.cover,
                 child: CustomNetworkImage(imageUrl: product?.image??"",
                  width: 160.h,
                   height: 160.w,
                               
                 ),
               ),
             ),
             Row(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Expanded(
                   child: Text(product?.name??"",style: TextStyle(
                     fontSize: 18.sp

                   ),
                     maxLines: 1,
                     overflow: TextOverflow.ellipsis,


                   ),
                 ),
               ],
             ),
             SizedBox(height: 8.h,),
             Row(

               children: [
                 Expanded(
                   child: Text(product?.price??"",style: TextStyle(
                     fontSize: 14.sp,
                     fontWeight: FontWeight.bold
                   )),
                 ),
                  Container(
                    height: 40.h,
                    width: 60.w,
                    color: Colors.black,
                    child: Center(
                      child: Text("Buy",style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp
                      ),),
                    ),
                  )


               ],
             )


           ]
         ),


       );
     }
   }
