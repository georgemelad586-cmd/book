


   import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/routes/app_route.dart';


class HomeAppBar extends StatelessWidget {
     const HomeAppBar({super.key});

     @override
     Widget build(BuildContext context) {
       return Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
         children: [
            Image.asset("assets/splash.png",width: 100.w),
            InkWell(
                onTap: (){
                  Navigator.pushNamed(context, AppRoute.searchScreen);
                },
                child: Icon(Icons.search))


         ]);
     }
   }
