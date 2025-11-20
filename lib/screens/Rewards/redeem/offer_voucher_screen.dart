import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class VoucherScreen extends StatefulWidget {
  final Map args;

  const VoucherScreen({super.key, required this.args});

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButtonWidget()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DimensHelper.dimens_30),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_60),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: const [
                        BoxShadow(
                          color: ColorHelper.secondaryGreyColor,
                          spreadRadius: 1.0,
                          blurRadius: 4.0,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Header
                        Text(widget.args['product'] ?? '',
                          style: const TextStyle(
                            fontSize: FontHelper.size_20,
                            fontWeight: FontHelper.bold,
                            color: ColorHelper.black,
                          ),
                        ),
                        const SizedBox(height: DimensHelper.dimens_20),

                        // Voucher Code
                        const Text(
                          'Voucher Code Generated',
                          style: TextStyle(
                            fontSize: FontHelper.size_18,
                            fontWeight: FontHelper.medium2,
                            color: ColorHelper.black,
                          ),
                        ),
                        const SizedBox(height: DimensHelper.dimens_30),

                        _buildPlanWidget(linkValue: widget.args["link"] ?? ""),

                        const SizedBox(height: DimensHelper.dimens_30),


                        _buildRowWidget(title: "Challenge name", titleValue: "${widget.args['title'] ?? ""}", maxLines: 2),
                        const Divider(color: ColorHelper.greyIcon2Color, height: DimensHelper.dimens_40),

                        (widget.args['percentage'] == null || widget.args['percentage'] == 0)
                            ? _buildRowWidget(titleValue: "Get \$ ${widget.args['amount'] ?? ""}")
                       : _buildRowWidget(titleValue: "Get \$ ${widget.args['percentage'] ?? ""}"),

                        widget.args['issuedAt'] == null ? const SizedBox() :
                        const Divider(color: ColorHelper.greyIcon2Color, height: DimensHelper.dimens_40),

                        widget.args['issuedAt'] == null ? const SizedBox() :
                        _buildRowWidget(title: 'Issued date', titleValue: getDayLabel(widget.args["issuedAt"] ?? "")),

                        const Divider(color: ColorHelper.greyIcon2Color, height: DimensHelper.dimens_40),

                        _buildRowWidget(title: 'Paid with', titleValue: AppString.centzCoins),


                      ],
                    ),
                  ),
                  statusChips(status: widget.args['status'] ?? "")
                ],
              ),
              const SizedBox(height: DimensHelper.dimens_20),
              Visibility(
                  visible: widget.args['status'].toString() == "issued",
                  child: _buildButton(context: context, link: widget.args['link'] ?? "",
                      status: widget.args['status'] ?? "")),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanWidget({String? title, linkValue}) {
    return Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(DimensHelper.dimens_16),
        // margin: const EdgeInsets.all(DimensHelper.dimens_30),
        decoration: BoxDecoration(
          color: ColorHelper.secondaryGreyColor,
          borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
        ),
        child: ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              title ?? 'Voucher link',
              style: const TextStyle(
                  fontSize: FontHelper.size_12,
                  fontWeight: FontHelper.medium2,
                  color: ColorHelper.greyIcon2Color
                // letterSpacing: 1.5,
              ),
            ),
            subtitle: Text(
              linkValue ?? 'link_here',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.medium2,
                color: ColorHelper.primaryColor,
                height: DimensHelper.dimens_2,
                letterSpacing: 1.5,
              ),
            ),
            trailing: GestureDetector(
                onTap: () {
                  setState(() {
                    toastMessage("${AppString.copyLink} : $linkValue" ?? "");
                    Clipboard.setData(ClipboardData(text: linkValue.toString()));
                  });
                  // toastMessage("copy : $linkValue");

                },
                child: const Icon(CupertinoIcons.rectangle_on_rectangle, color: ColorHelper.primaryColor))
        )
    );
  }

}

Widget _buildRowWidget({String? title, titleValue, maxLines}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Flexible(
        child: Text(
          title ?? 'Benefits',
          maxLines: maxLines ?? 10,
          style: const TextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontHelper.medium,
            color: ColorHelper.greyIcon2Color,
            // letterSpacing: 1.5,
          ),
        ),
      ),
      Flexible(
        child: Text(
          titleValue ?? 'Flat Rs 250 on Casual Sneakers',
          style: const TextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontHelper.medium,
              color: ColorHelper.greyIcon2Color
            // letterSpacing: 1.5,
          ),
        ),
      ),
    ],
  );
}


Widget _buildButton({required BuildContext context, link, status}) {
  return BlocProvider(
    create: (context) => RedeemStatusCubit(),
    child: Padding(
      padding: const EdgeInsets.all(DimensHelper.dimens_30),
      child: CommonButton(
        onPress: () {
          if (link != null && link
              .toString()
              .isNotEmpty) {
            final sanitizedLink = link!.startsWith('http') ? link! : 'https://$link';

            StorageHelper().setVoucherLink(sanitizedLink);
            Navigator.pushNamed(
              context,
              RouteName.commonWebView,
              arguments: {'url': sanitizedLink, 'title': ""},
            ).then((value) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<RedeemStatusCubit>().getRedeemStatusData(giftLink: sanitizedLink);
              });
            });
          }
        },
        child: arrowButtonRow(
          title: AppString.goToSite,
          leftIconColor: Colors.transparent,
          rightIconColor: ColorHelper.secondaryColor,
        ),
      ),
    ),
  );
}


Widget statusChips({String? status}) {
  return Align(
    alignment: Alignment.topRight,
    child: Container(
      decoration: const BoxDecoration(
        color: ColorHelper.secondaryGreyColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(DimensHelper.dimens_20)),
        boxShadow: [
          BoxShadow(
            color: ColorHelper.greyIcon2Color,
            offset: Offset(-4, 10.0),
            spreadRadius: 1.0,
            blurRadius: 4.0,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_10),
      child: Text(status?.toLowerCase() != "claimed" ? "Not Claimed yet" : status?.toUpperCase() ?? "",
        style: const TextStyle(fontWeight: FontHelper.medium2,
            color: ColorHelper.primaryColor,
            fontSize: FontHelper.size_14),),
    )
    ,
  );
}


// Widget _buildButton({context, link, status}) {
//   return Padding(
//     padding: const EdgeInsets.all(DimensHelper.dimens_30),
//     child: BlocConsumer<RedeemStatusCubit, RedeemStatusState>(
//       listener: (context, state) {
//         if (state is RedeemStatusLoaded) {
//           if (state.redeemStatusModel.success == true) {
//             Navigator.pushNamed(
//               context,
//               RouteName.commonWebView,
//               arguments: {'url': link ?? "", 'title': ""},
//             );
//           }
//
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             context.read<RewardsCubit>().getRewardsData(type: "discount");
//           });
//         }
//         else if (state is RedeemStatusError) {
//           // toastMessage(AppString.somethingWentWrong);
//         }
//       },
//       builder: (context, state) {
//         return CommonButton(
//           onPress: () {
//             if (state is! RedeemStatusLoading) {
//               context.read<RedeemStatusCubit>().getRedeemStatusData(
//                 context: context,
//                 giftLink: link,
//               );
//             }
//           },
//           child: state is RedeemStatusLoading
//               ? loadingButton()
//               : arrowButtonRow(
//             title: AppString.goToSite,
//             leftIconColor: Colors.transparent,
//             rightIconColor: ColorHelper.secondaryColor,
//           ),
//         );
//       },
//     ),
//   );
// }
