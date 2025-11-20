import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class AboutCentzCoins extends StatelessWidget {
  final Map args;
  const AboutCentzCoins({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
             title: Text(args['title']??"",
              style: const TextStyle(color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_22, fontWeight: FontHelper.bold)
      ),
          leading: const BackButtonWidget()
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            const SizedBox(height: DimensHelper.dimens_10,),

       // Text(
       //    AppString.dummyText,
       //    style: TextStyle(
       //      color: ColorHelper.greyColor,
       //      fontSize: FontHelper.size_16,
       //      fontWeight: FontHelper.regular,
       //    ),
       //  ),
            BlocBuilder<StaticContentCubit, StaticContentState>(
              builder: (context, state) {
                if (state is StaticContentLoading) {
                  return _buildShimmerPlaceholder();
                } else if (state is StaticContentLoaded) {
                  return  HtmlTextConverterWidget(htmlData: state.staticContentModel.data?.content ?? 'No content available');
                //   Text(
                  //   htmlWidget(htmlData: state.staticContentModel.data?.content ?? 'No content available'),
                  //   style: const TextStyle(
                  //     color: ColorHelper.greyColor,
                  //     fontSize: FontHelper.size_16,
                  //     fontWeight: FontHelper.regular,
                  //   ),
                  // );
                } else if (state is StaticContentError) {
                  return const Text(
                    AppString.somethingWentWrong,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.regular,
                    ),
                  );
                } else {
                  return const Text(
                    AppString.dummyText,
                    style: TextStyle(
                      color: ColorHelper.greyColor,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.regular,
                    ),
                  );
                }
              },
            ),


            const SizedBox(height: DimensHelper.dimens_30,),


          ],
        ),
      ),
    );
  }

  // Widget _buildShimmerPlaceholder() {
  //   return Shimmer.fromColors(
  //     baseColor: Colors.grey[300]!,
  //     highlightColor: Colors.grey[100]!,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: List.generate(3, (index) {
  //         return Container(
  //           margin: const EdgeInsets.symmetric(vertical: 8),
  //           height: 16,
  //           width: double.infinity,
  //           color: Colors.white,
  //         );
  //       }),
  //     ),
  //   );
  // }

  Widget _buildShimmerPlaceholder() {
    return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: const Text(AppString.dummyText)
    );
  }

}
