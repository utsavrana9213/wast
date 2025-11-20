import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
   String title = "Lorem Ipsum";
   String description ="Lorem Ipsum is simply dummy text of the printing and typesetting industry.";


   final List<Map<String, String>> contentList = [
     {
     'title': 'Track Your Fitness in Real-Time',
       'description': 'Monitor your calories burned, distance, and steps as you move — all in one place for a healthier lifestyle.',
     'image': AppImages.onboarding01
     },
     {
     'title': 'Google Health fit & Apple Health kit Integration',
       'description': 'Sync seamlessly with your app to access fitness, location, and call features on the go.',
     'image': AppImages.onboarding02
     },
     {
       'title': 'Set and Achieve Daily Goals',
       'description': 'Stay motivated with progress tracking. Visualize your daily and weekly achievements in fitness, nutrition, and more.',
       'image': AppImages.onboarding03
     },
     {
       'title': 'Get Deeper Workout Insights',
       'description': ' Analyze your performance trends with smart analytics and optimize your training for better results every day.',
       'image': AppImages.onboarding04
     }
   ];

  int _current = 0;
 final CarouselSliderController _controller = CarouselSliderController();


  @override
  Widget build(BuildContext context) {

    return Scaffold(
        body: SafeArea(
          // bottom: false,
          child:
          // Column(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
              CarouselSlider(
                 carouselController: _controller,
                  options: CarouselOptions(
                      height: 65.h,
                      viewportFraction: 1.0,
                      autoPlay: false,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _current = index;
                        });
                      }
                  ),
                  items: contentList.map((content) => viewContent(content)).toList()
              ),

              // const SizedBox(height: DimensHelper.dimens_10),


          //   ],
          // ),
        ),

      bottomSheet: _buildBottomSheet(),
    );
  }

   Widget _buildBottomSheet() {
     return Container(
       decoration: const BoxDecoration(
         color: ColorHelper.primaryColor,
         borderRadius: BorderRadius.only(
           topRight: Radius.circular(DimensHelper.dimens_40),
           topLeft: Radius.circular(DimensHelper.dimens_40),
         ),
       ),
       padding: EdgeInsets.symmetric(
         horizontal: context.globalSize.width / DimensHelper.dimens_10,
       ),
       child: Column(
         mainAxisSize: MainAxisSize.min,
         mainAxisAlignment: MainAxisAlignment.end,
         children: [
           const SizedBox(height: DimensHelper.dimens_30),
           Text(
             contentList[_current]['title'] ?? '',
             style: const TextStyle(
               color: ColorHelper.whiteColor,
               fontWeight: FontHelper.bold,
               fontSize: FontHelper.size_18,
             ),
             textAlign: TextAlign.center,
           ),
           const SizedBox(height: DimensHelper.dimens_20),
           Text(
             contentList[_current]['description'] ?? '',
             style: const TextStyle(
               color: ColorHelper.whiteColor,
               fontWeight: FontHelper.regular,
               fontSize: FontHelper.size_14,
             ),
             textAlign: TextAlign.center,
           ),
           const SizedBox(height: DimensHelper.dimens_30),
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               // Skip button removed to enforce complete onboarding
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: contentList.asMap().entries.map((entry) {
                   return Container(
                     height: DimensHelper.dimens_10,
                     width: DimensHelper.dimens_10,
                     margin:
                     const EdgeInsets.symmetric(horizontal: 4, vertical: 20),
                     decoration: BoxDecoration(
                       color: (_current == entry.key)
                           ? ColorHelper.primaryLight2Color
                           : ColorHelper.nonDotColor,
                       shape: BoxShape.circle,
                     ),
                   );
                 }).toList(),
               ),
               InkWell(
                 onTap: () {
                   if (_current < contentList.length - 1) {
                     _controller.nextPage();
                   } else {
                     Navigator.pushNamedAndRemoveUntil(context, RouteName.logIn, (route) => false);
                     // showSelectionPopup(context);
                   }
                 },
                 child: Text(
                   _current < contentList.length - 1
                       ? "      ${AppString.next}"
                       : AppString.continues,
                   style: const TextStyle(
                     color: ColorHelper.whiteColor,
                     fontSize: FontHelper.size_18,
                     fontWeight: FontHelper.regular,
                   ),
                 ),
               ),
             ],
           ),
           const SizedBox(height: DimensHelper.dimens_30),
         ],
       ),
     );
   }



  Widget viewContent (content) {
    return  Image.asset(content['image'], fit: BoxFit.contain,
      alignment: Alignment.center,
      width: context.globalSize.height/DimensHelper.dimens_3
    );
      // height: context.globalSize.height/DimensHelper.dimens_3);
  }
}