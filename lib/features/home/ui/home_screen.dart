
import 'package:bookstore/features/home/ui/product_item.dart';
import 'package:bookstore/features/home/ui/slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../cubit/home_cubit.dart';
import 'home_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
         children: [
          HomeAppBar(),
           SizedBox(height: 20.h,),
           HomeSlider(),
           SizedBox(height: 20.h,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Best Seller",style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold
                ),),
              ],
            ),
            SizedBox(height: 20.h,),
           BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) =>current is SliderLoadingState||
        current is BestSellerSuccessState||current is BestSellerErrorState,

             builder: (context, state) {
             if(state is SliderLoadingState){
               return  Expanded(
                   child: Skeletonizer(
                     enabled: true,
                     child: GridView.builder(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                         crossAxisSpacing: 11.w,
                         mainAxisSpacing: 11.h,
                         childAspectRatio: 0.7
                     ) ,
                       itemCount: 6,
                       itemBuilder: (context,index){
                         return ProductItem(
                                      product: null,

                         );
                       },),
                   ),

               );
             }else if(state is BestSellerSuccessState) {
               return  Expanded(
                 child: GridView.builder(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                     crossAxisSpacing: 11.w,
                     mainAxisSpacing: 11.h,
                     childAspectRatio: 0.7
                 ) ,
                   itemCount: state.products?.length,
                   itemBuilder: (context,index){
                     return ProductItem(
                       product: state.products?[index],

                     );
                   },),
               );

             }
             else{
               return Text("Error");
             }



           })

         ],

      ),
    );
  }
}

