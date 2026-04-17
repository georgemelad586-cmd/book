




import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../home/cubit/home_cubit.dart';
import '../../home/ui/product_item.dart';
import '../cubit/search_cubit.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [

             TextField(
                 onTapOutside: (v) {
                   FocusScope.of(context).unfocus();
                 },
                 onChanged: (v){
                context.read<SearchCubit>().search(v);
               },
                
               cursorColor: Colors.grey,
               decoration: InputDecoration(
              hint: Text("Search"),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12)
              ),
                focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey
          )

             )
               )
                ),
              SizedBox(height: 20.h,),

              BlocBuilder<SearchCubit, SearchState>(


                  builder: (context, state) {
                    if(state is SearchLoadingState){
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
                    }else if(state is SearchSuccessState) {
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
        ),
      ),
    );
  }
}
