



     import 'package:bookstore/core/thems/app_colors.dart';
import 'package:bookstore/features/wishlist/ui/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../gen/assets.gen.dart';
import '../../cart/ui/cart_screen.dart';
import '../../home/cubit/home_cubit.dart';
import '../../home/ui/home_screen.dart';
import '../../profile/ui/profile_screen.dart';


class BottomNavBarScreen extends StatefulWidget {
       const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int activeIndex = 0;
    List<Widget> screens = [
       BlocProvider(
  create: (context) => HomeCubit()..getSlider()..getBestSeller(),
  child: HomeScreen(),
),
      WishlistScreen(),
      CartScreen(),
      ProfileScreen(),

    ];



       @override
       Widget build(BuildContext context) {
         return Scaffold(
           body:SafeArea(child: screens[activeIndex]) ,

         bottomNavigationBar: BottomNavigationBar(
           currentIndex: activeIndex,
             onTap:(index){
               setState(() {
                 activeIndex = index;
               });
              //  selectedItemColor: AppColors.primaryColor;
             } ,
             type: BottomNavigationBarType.fixed,
             items: [
           BottomNavigationBarItem(icon:SvgPicture.asset( Assets.icons.homeSvg,
             colorFilter:ColorFilter.mode(activeIndex == 0 ? AppColors.primaryColor:Colors.grey, BlendMode.srcIn) ,
           ), label: ''),
           BottomNavigationBarItem(icon: SvgPicture.asset(Assets.icons.category,
               colorFilter:ColorFilter.mode(activeIndex == 1 ? AppColors.primaryColor:Colors.grey, BlendMode.srcIn)
           ), label: ''),
           BottomNavigationBarItem(icon: SvgPicture.asset(Assets.icons.bookmarkSvg,
               colorFilter:ColorFilter.mode(activeIndex == 2 ? AppColors.primaryColor:Colors.grey, BlendMode.srcIn)), label: ''),
           BottomNavigationBarItem(icon: SvgPicture.asset(Assets.icons.profileSvg,
               colorFilter:ColorFilter.mode(activeIndex == 3 ? AppColors.primaryColor:Colors.grey, BlendMode.srcIn)), label: ''),




         ]),

         );
       }
}
