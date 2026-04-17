import 'package:bookstore/core/thems/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../cubit/home_cubit.dart';

class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>current is SliderLoadingState||
          current is SliderSuccessState||current is SliderErrorState,

      builder: (context, state) {
        if (state is SliderLoadingState) {
          return Skeletonizer(
            enabled: true,
            child: Container(
              height: 150.h,
              width: double.infinity,
              color: Colors.grey,
            ),
          );
        } else if (state is SliderErrorState) {
          return const Center(child: Text('Error loading sliders'));
        } else if (state is SliderSuccessState) {
          return Column(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 160.h,
                  autoPlay: true,
                  viewportFraction: 1.0,
                  onPageChanged: (index, r) {
                    setState(() {
                      activeIndex = index;
                    });
                  },
                  autoPlayInterval: const Duration(seconds: 3),
                ),
                items: state.sliders.map((i) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.network(
                            i.image,
                            fit: BoxFit.fill,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              width: double.infinity,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image, size: 40),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 12.h),
              AnimatedSmoothIndicator(
                activeIndex: activeIndex,
                count: state.sliders.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8.h,
                  dotWidth: 8.w,
                  activeDotColor: AppColors.primaryColor,
                  dotColor: Colors.grey.shade300,
                ),
              )
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
