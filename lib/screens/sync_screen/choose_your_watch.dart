// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:centavizers/utils/globle_context.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:loading_indicator/loading_indicator.dart';
// import 'package:sizer/sizer.dart';
// import '../../components/app_buttons.dart';
// import '../../cubits/sync_data/post_sync_data_cubit.dart';
// import '../../helpers/color_helper.dart';
// import '../../helpers/dimens_helper.dart';
// import '../../helpers/font_helper.dart';
// import '../../helpers/string_helper.dart';
// import '../../models/sync_model/choose_watch_model.dart';
// import '../../routes/routes_name.dart';
// import '../../utils/app_images.dart';
// import '../../utils/loading_indicator.dart';
// import '../auth_screen/login_screen.dart';
//
//
// class ChooseYourWatchScreen extends StatefulWidget {
//   const ChooseYourWatchScreen({super.key});
//
//   @override
//   State<ChooseYourWatchScreen> createState() => _ChooseYourWatchScreenState();
// }
//
// class _ChooseYourWatchScreenState extends State<ChooseYourWatchScreen> {
//   int _currentIndex = 0;
//   final CarouselSliderController _carouselController = CarouselSliderController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorHelper.whiteColor,
//       appBar: AppBar(
//         backgroundColor: ColorHelper.whiteColor,
//         // leading: const BackButtonWidget(),
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildCarouselSlider(),
//                 _buildIndicator(),
//                 const SizedBox(height: DimensHelper.dimens_40),
//                 _buildSyncButton(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCarouselSlider() {
//     return CarouselSlider(
//       carouselController: _carouselController,
//       options: CarouselOptions(
//         scrollPhysics: const BouncingScrollPhysics(),
//         height: 65.h,
//         viewportFraction: 1.0,
//         autoPlay: false,
//         onPageChanged: (index, reason) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//       ),
//       items: contentList.map((content) => _buildContentView(content)).toList(),
//     );
//   }
//
//   Widget _buildIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: contentList.asMap().entries.map((entry) {
//         return Container(
//           height: DimensHelper.dimens_10,
//           width: (_currentIndex == entry.key) ? DimensHelper.dimens_24 : DimensHelper.dimens_10,
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
//             color: (_currentIndex == entry.key) ? ColorHelper.primaryColor : ColorHelper.greyIcon2Color,
//           ),
//         );
//       }).toList(),
//     );
//   }
//
//   Widget _buildContentView(Map<String, String> content) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             contentList[_currentIndex]['title'] ?? '',
//             style: const TextStyle(
//               color: ColorHelper.primaryColor,
//               fontSize: FontHelper.size_22,
//               fontWeight: FontHelper.bold,
//             ),
//           ),
//           const SizedBox(height: DimensHelper.dimens_10),
//           Text(
//             content['description'] ?? '',
//             style: const TextStyle(
//               color: ColorHelper.greyColor,
//               fontSize: FontHelper.size_16,
//               fontWeight: FontHelper.regular,
//             ),
//           ),
//           const SizedBox(height: DimensHelper.dimens_40),
//           _buildWatchDetails(content),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWatchDetails(Map<String, String> content) {
//     return Center(
//       child: Column(
//         children: [
//           Text(
//             content['watch_brand'] ?? "",
//             style: const TextStyle(
//               color: ColorHelper.primaryColor,
//               fontSize: FontHelper.size_22,
//               fontWeight: FontHelper.bold,
//             ),
//           ),
//           const SizedBox(height: DimensHelper.dimens_40),
//           Image.asset(
//             content['image'] ?? '',
//             width: context.globalSize.width / 1.5,
//             height: context.globalSize.height / 3.5,
//             fit: BoxFit.fill,
//           ),
//           Image.asset(
//             content['blurImage'] ?? '',
//             width: context.globalSize.width / 1.2,
//             fit: BoxFit.fill,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSyncButton() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: context.globalSize.width / DimensHelper.dimens_20),
//       child: CommonButton(
//         onPress: () {
//           _showBottomSheet(context);
//         },
//         child: arrowButtonRow(
//           title: AppString.continues,
//           leftIconColor: Colors.transparent,
//           rightIconColor: ColorHelper.secondaryColor,
//         ),
//       ),
//     );
//   }
//
//
//
//   void _showBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       // isDismissible: true,
//       context: context,
//       elevation: 0,
//       backgroundColor: ColorHelper.primaryColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_40)),
//       ),
//       builder: (BuildContext context) {
//         return _buildBottomSheetWidget(context); // Your bottom sheet widget
//       },
//     );
//   }
//
//   Widget _buildBottomSheetWidget(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: Container(
//         width: double.maxFinite,
//         decoration: const BoxDecoration(
//             color: ColorHelper.primaryColor,
//             borderRadius: BorderRadius.only(
//               topRight: Radius.circular(DimensHelper.dimens_40),
//               topLeft: Radius.circular(DimensHelper.dimens_40),
//             )
//         ),
//         padding: EdgeInsets.symmetric(horizontal: context.globalSize.width/DimensHelper.dimens_10),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Image.asset(AppImages.syncWatch,
//               width: context.globalSize.width/DimensHelper.dimens_4,
//               height: context.globalSize.height/DimensHelper.dimens_4,
//             ),
//             const Text(
//               AppString.watchSelectConfirmation,
//               style:  TextStyle(
//                 color: ColorHelper.whiteColor,
//                 fontWeight: FontHelper.regular,
//                 fontSize: FontHelper.size_16,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: DimensHelper.dimens_40),
//
//             // CommonButton(
//             //   bgColor: ColorHelper.whiteColor,
//             //   onPress: () => Navigator.pushNamed(context, RouteName.syncWatchData),
//             //   child:
//             //   // state is UserLogInLoading ? loadingButton() :
//             //   arrowButtonRow(
//             //     title: AppString.confirm,
//             //     titleColor: ColorHelper.primaryColor,
//             //     leftIconColor: Colors.transparent,
//             //     rightIconColor: ColorHelper.secondaryColor,
//             //   ),
//             // ),
//             _buildConfirmButton(),
//             const SizedBox(height: DimensHelper.dimens_20),
//
//             CommonButton(
//               bgColor: ColorHelper.primaryColor,
//               onPress: ()=>Navigator.pop(context),
//               child:
//               // state is UserLogInLoading ? loadingButton() :
//               arrowButtonRow(
//                 title: AppString.cancel,
//                 titleColor: ColorHelper.whiteColor,
//                 leftIconColor: Colors.transparent,
//                 rightIconColor: Colors.transparent
//               ),
//             ),
//             const SizedBox(height: DimensHelper.dimens_40),
//
//           ],
//         ),
//       ),
//     );
//   }
//
//
//
//   Widget _buildConfirmButton() {
//     return BlocProvider(
//       create: (_) => PostSyncDataCubit(),
//       child: BlocBuilder<PostSyncDataCubit, PostSyncDataState>(
//         builder: (context, state) {
//       if (state is PostSyncDataLoaded) {
//         // isSynced = true;
//         Future.microtask(() {
//           Navigator.pushNamedAndRemoveUntil(context, RouteName.syncWatchData, (route) => false);
//           // Navigator.pushNamed(context, RouteName.syncWatchData);
//         });
//       }
//           return CommonButton(
//             bgColor: ColorHelper.whiteColor,
//             onPress: () {
//               if (state is PostSyncDataLoading) {
//                 return;
//               }
//               context.read<PostSyncDataCubit>().postSyncData(context, []);
//             },
//             child: state is PostSyncDataLoading ?
//             loadingButton(color: ColorHelper.primaryColor) :
//             arrowButtonRow(
//               title: AppString.confirm,
//               titleColor: ColorHelper.primaryColor,
//               leftIconColor: Colors.transparent,
//               rightIconColor: ColorHelper.secondaryColor,
//             ),
//           );
//         },
//       ),
//     );
//   }
//
// }
//
