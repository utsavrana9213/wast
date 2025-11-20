
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../cubits/wallet/user_transection/user_transection_cubit.dart';
import '../../cubits/wallet/user_transection/user_transection_state.dart';
import '../../models/wallet_model/user_trasection_history.dart';
import '../../models/wallet_model/transection_model.dart';

class TransactionHistory extends StatefulWidget {
  const TransactionHistory({super.key});

  @override
  State<TransactionHistory> createState() => _TransactionHistoryState();
}

class _TransactionHistoryState extends State<TransactionHistory> with TickerProviderStateMixin {
  late TabController mainTabController;
  late TabController storeTabController;
  late ScrollController  _scrollController;
  // final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    mainTabController = TabController(length: 2, vsync: this);
    storeTabController = TabController(length: 2, vsync: this);
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    mainTabController.dispose();
    storeTabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }


  callingApiPage(){
    WidgetsBinding.instance.addPostFrameCallback((callback){

    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppString.transactionHistory,
          style: TextStyle(
            color: ColorHelper.primaryColor,
            fontSize: FontHelper.size_22,
            fontWeight: FontHelper.bold,
          ),
        ),
        leading: const BackButtonWidget(),
        bottom: TabBar(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_16),
          controller: mainTabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.black,
          labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
          indicator: BoxDecoration(color: ColorHelper.primaryColor, borderRadius: BorderRadius.circular(30)),
          indicatorPadding: const EdgeInsets.all(DimensHelper.dimens_4),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(text: AppString.otherHistory,),
            Tab(text: AppString.storeHistory),
          ],
        ),
      ),

      body: SafeArea(
        child: TabBarView(
          controller: mainTabController,
          children: [
            // Reward History content
            _contentBuilder(context),
            // Store History with nested TabBar
            Column(
              children: [
                // Wrap(children: [
                //  OutlinedButton(onPressed: (){}, child: Text("data0"),),
                //   SizedBox(width: DimensHelper.dimens_20),
                //   Text("data1"),
                // ],),
                commanTab(
                  controller: storeTabController,
                  tab1stTitle: AppString.vouchers,
                  tab2ndTitle: '\t\t${AppString.offer}\t\t'
                ),

                Expanded(
                  child: TabBarView(
                    controller: storeTabController,
                    children:  [
                      VoucherTab(controller : _scrollController),
                      OffersTab(controller : _scrollController),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



class VoucherTab extends StatelessWidget {
  ScrollController controller;
  VoucherTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return _transactionList(context, filter: 'reward', controller: controller);
  }
}


class OffersTab extends StatelessWidget {
  ScrollController controller;
  OffersTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return _transactionList(context, filter: 'offer', controller: controller);
  }
}


Widget _transactionList(BuildContext context, {required String filter, controller}) {
  return BlocBuilder<UserTransectionCubit, UserTransectionState>(
    buildWhen: (previous, current) => current is! TransectionInitial,
    builder: (context, state) {
      if (state is UserTransectionLoading) {
        return commonBoxShimmer(
          height: 600.0,
          scrollDirection: Axis.vertical,
          itemCount: 6,
          gapPadding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
          padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
        );
      } else if (state is UserTransectionError) {
        return const Center(child: Text("Error loading transactions"));
      } else if (state is UserTransectionLoaded) {
        // final filteredData = state.userTransectionModel.data ??[];
        final filteredData = state.userTransectionModel.data!.where((e) => e.type == filter).toList();

        if (filteredData.isEmpty) {
          return Center(
            child: Text(AppString.noDataFound,
                style: TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_16,
                  height: 4.h,
                  fontWeight: FontHelper.bold,
                )),
          );
        }
        return CupertinoScrollbar(
          // controller: controller,
          child: RefreshIndicator(
            onRefresh: () => context.read<UserTransectionCubit>().refreshUserTransactions(),
            child: ListView.separated(
              // controller: controller,
              padding: const EdgeInsets.all(16.0),
              itemCount: filteredData.length,
              physics: const BouncingScrollPhysics(),
              separatorBuilder: (context, i)=> const SizedBox(height: DimensHelper.dimens_12),
              itemBuilder: (context, index) {
                return buildTransactionTile(context, filteredData[index]);
              },
            ),
          ),
        );
      }
      return const SizedBox();
    },
  );
}


Widget buildTransactionTile(BuildContext context, UserTransectionData data) {
  return  Container(
    padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14),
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
    child: ListTile(
      // contentPadding: const EdgeInsets.all(12),
      contentPadding: EdgeInsets.zero,
      leading: buildImage(image: data.image.toString()??""),
      onTap: (){
        WidgetsBinding.instance.addPostFrameCallback((callback){
          Navigator.pushNamed(context, RouteName.voucher,
              arguments: {
                "title": data.name?? "",
                "product": data.discountOnProduct ?? "",
                "percentage": data.discountPercentage ?? 0,
                "link": data.voucherLink??"",
                "status": data.status??'',
                "issuedAt": data.expiryDate
              });
        });
      },
      title: Text(
          data.name ?? 'No title',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: ColorHelper.blackColor,
            fontSize: DimensHelper.dimens_16,
            fontWeight: FontWeight.bold,
          )
      ),
      subtitle: Text(
        DateFormat("MMM dd, yyyy - hh:mm aaa").format(DateTime.parse(data.issuedAt ?? DateTime.now().toString())),
        style: const TextStyle(
            color: ColorHelper.greyIcon2Color,
            fontSize: DimensHelper.dimens_12,
            fontWeight:  FontHelper.medium
        ),
      ),

      trailing: SizedBox(
        width: DimensHelper.dimens_80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Flexible(
              child: Text(
                  data.type == "offer"
                      ? ('${data.discountPercentage.toString() ?? '0'} % off')
                      : (data.discountAmmount?.toString() ?? '0'),
                  style: const TextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.bold,
                      color: ColorHelper.secondaryColor)),
            ),
            const  SizedBox(width: DimensHelper.dimens_8),
            data.type == "offer" ? const SizedBox() :
            customAssetImage(imgName:AppImages.coinIcon, height: DimensHelper.dimens_20),

          ],
        ),
      ),
    ),
  );
}


Widget _contentBuilder(BuildContext context) {
  return BlocBuilder<TransectionCubit, TransectionState>(
    buildWhen: (previous, current) => current is! TransectionInitial,
    builder: (context, state) {
      if (state is TransectionLoading) {
        return commonBoxShimmer(
          height: 600.0,
          scrollDirection: Axis.vertical,
          itemCount: 6,
          gapPadding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
          padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
        );
      }
      else if (state is TransectionError) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Error loading transactions"),
            const SizedBox(height: DimensHelper.dimens_10),
            OutlinedButton(
              onPressed: () => context.read<TransectionCubit>().refreshTransactions(),
              child: const Text('Retry'),
            ),
          ],
        );
      }
      else if (state is TransectionLoaded) {
        final items = state.transectionModel.data?.items ?? [];
        final paginationData = state.transectionModel.data;
        
        if (items.isEmpty) {
          return Center(
            child: Text(AppString.noDataFound,
                style: TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_16,
                  height: 4.h,
                  fontWeight: FontHelper.bold,
                )),
          );
        }
        
        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => context.read<TransectionCubit>().refreshTransactions(),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16.0),
                  separatorBuilder: (context, i) => const SizedBox(height: DimensHelper.dimens_12),
                  itemCount: items.length,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    return _buildOtherHistoryTile(context, items[index]);
                  }
                ),
              ),
            ),
            if (paginationData != null && (paginationData.hasPrevPage == true || paginationData.hasNextPage == true))
              _buildPaginationControls(context, paginationData),
          ],
        );
      }
      return const SizedBox();
    },
  );

}



/// Build transaction tile for "Other History" tab
Widget _buildOtherHistoryTile(BuildContext context, TransactionsData transaction) {
  final isCredit = transaction.type?.toLowerCase() == 'credit';
  final amount = transaction.amount?.toString() ?? '0';
  final sign = isCredit ? '+' : '-';
  final color = isCredit ? const Color(0xFF16a34a) : const Color(0xFFdc2626);
  final backgroundColor = isCredit ? const Color(0xFFf0fdf4) : const Color(0xFFfef2f2);
  final title = transaction.getSourceLabel();
  final subtitle = transaction.description ?? '';
  final date = transaction.date != null 
      ? DateFormat("MMM dd, yyyy - hh:mm aaa").format(DateTime.parse(transaction.date!))
      : '';

  return Container(
    padding: const EdgeInsets.all(DimensHelper.dimens_12),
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
    child: Row(
      children: [
        // Left badge (C/D indicator)
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              isCredit ? 'C' : 'D',
              style: TextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontHelper.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(width: DimensHelper.dimens_12),
        // Middle content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontHelper.bold,
                  color: ColorHelper.blackColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: DimensHelper.dimens_4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: FontHelper.size_12,
                    color: ColorHelper.greyIcon2Color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (date.isNotEmpty) ...[
                const SizedBox(height: DimensHelper.dimens_2),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: FontHelper.size_11,
                    color: ColorHelper.greyIcon2Color,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: DimensHelper.dimens_8),
        // Right amount
        Row(
          children: [
            Text(
              '$sign$amount',
              style: TextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.bold,
                color: color,
              ),
            ),
            const SizedBox(width: DimensHelper.dimens_4),
            customAssetImage(
              imgName: AppImages.coinIcon,
              height: DimensHelper.dimens_20,
            ),
          ],
        ),
      ],
    ),
  );
}

/// Build pagination controls
Widget _buildPaginationControls(BuildContext context, dynamic paginationData) {
  final currentPage = paginationData.currentPage ?? 1;
  final totalPages = paginationData.totalPages ?? 1;
  final hasPrev = paginationData.hasPrevPage ?? false;
  final hasNext = paginationData.hasNextPage ?? false;

  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: DimensHelper.dimens_16,
      vertical: DimensHelper.dimens_12,
    ),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(
        top: BorderSide(color: ColorHelper.secondaryGreyColor, width: 1),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Previous button
        SizedBox(
          width: 80,
          child: ElevatedButton(
            onPressed: hasPrev
                ? () => context.read<TransectionCubit>().previousPage()
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorHelper.primaryColor,
              disabledBackgroundColor: ColorHelper.secondaryGreyColor,
              padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Prev',
              style: TextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontHelper.medium,
                color: ColorHelper.whiteColor,
              ),
            ),
          ),
        ),
        // Page indicator
        Text(
          'Page $currentPage / $totalPages',
          style: const TextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontHelper.medium,
            color: ColorHelper.primaryColor,
          ),
        ),
        // Next button
        SizedBox(
          width: 80,
          child: ElevatedButton(
            onPressed: hasNext
                ? () => context.read<TransectionCubit>().nextPage()
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorHelper.primaryColor,
              disabledBackgroundColor: ColorHelper.secondaryGreyColor,
              padding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Next',
              style: TextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontHelper.medium,
                color: ColorHelper.whiteColor,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget buildImage({String? image}) {
  return customNetworkImage(
      bgColor: Colors.transparent,
      imgUrl: image,
      width: 48,
      height: 48,
      radius: DimensHelper.dimens_12,
      fit: BoxFit.fill,
      loadingWidget: Container(
        width: double.maxFinite,
        color: Colors.grey[300],
        child: const LoadingIndicator(
          indicatorType: Indicator.lineScale,
          colors: [ColorHelper.whiteColor],
          backgroundColor: ColorHelper.noColor,
          strokeWidth: DimensHelper.dimens_1,
        ),
      )
  );
}


Widget tabButton(text){
  return   Card.outlined(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
        child: Tab(text:text??""),
      ));
}

//-----tab bar widget----

Widget commanTab({required controller, tab1stTitle, tab2ndTitle,}){
  return Align(
    alignment: Alignment.centerRight,
    child: TabBar(
      padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_16),
      controller: controller,
      labelColor: Colors.white,
      unselectedLabelColor: Colors.black,
      labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
      indicator: BoxDecoration(color: ColorHelper.primaryColor, borderRadius: BorderRadius.circular(DimensHelper.dimens_30)),
      indicatorPadding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_4),
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
      tabAlignment: TabAlignment.center,
      tabs: [
        Tab(text: tab1stTitle ?? "Other History"),
        Tab(text: tab2ndTitle ?? "Store History"),
      ],
    ),
  );
}









