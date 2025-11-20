import 'package:flutter/material.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final ScrollController _scrollController = ScrollController();
  bool isButtonShow = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<GetNotificationLogCubit>().getGetNotificationLogData();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<GetNotificationLogCubit>().getGetNotificationLogData();
      }
    });
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final cubit = context.read<GetNotificationLogCubit>();
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (Platform.isIOS) {
          if (details.primaryVelocity != null && details.primaryVelocity! > 200) {
            context.read<TotalNotifyCountCubit>().totalNotifyCount();
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppString.notification,
              style: TextStyle(fontSize: DimensHelper.dimens_22,
                color: ColorHelper.primaryColor,
                fontWeight: FontWeight.bold,
              )),
          leading: BackButtonWidget(onPress: () {
            WidgetsBinding.instance.addPostFrameCallback((callback) {
              context.read<TotalNotifyCountCubit>().totalNotifyCount();
            });
            Navigator.pop(context);
          },),
        ),

        bottomNavigationBar: CommonButton(onPress: () {
          setState(() {});
          context.read<GetNotificationLogCubit>().isButton;
          if (context.read<GetNotificationLogCubit>().hasMoreData) {
            context.read<GetNotificationLogCubit>().getGetNotificationLogData(isRefresh: false);
          }
          else {
            toastMessage(AppString.noMoreData);
          }
        },
            buttonMargin: EdgeInsets.symmetric(
                horizontal: context.globalSize.width / DimensHelper.dimens_20,
                vertical: context.globalSize.height / DimensHelper.dimens_30
            ),
            buttonText: AppString.loadMore
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            WidgetsBinding.instance.addPostFrameCallback((callback) {
              context.read<GetNotificationLogCubit>().getGetNotificationLogData(isRefresh: true);
            });
          },
          child: BlocConsumer<GetNotificationLogCubit, GetNotificationLogState>(
            listener: (context, state) {
              if (state is GetNotificationLogLoaded) {
                context.read<TotalNotifyCountCubit>().totalNotifyCount();
              }
            },
            builder: (context, state) {
              if (state is GetNotificationLogLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is GetNotificationLogLoaded) {
                final notifications = state.getNotificationLogsModel.data?.notifications ?? [];
                if (notifications.isEmpty) {
                  return noNotificationWidget();
                }
                final unread = notifications.where((n) => n.isReaded == false).toList();

                return ListView(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    unread.length == 0 ? const SizedBox() :
                    NotificationSection(
                      title: 'Unread',
                      count: unread.length,
                      notifications: unread,
                    ),
                    unread.length == 0 ? const SizedBox() :
                    const SizedBox(height: 20),
                    NotificationSection(
                      title: 'All Notifications',
                      count: notifications.length,
                      notifications: notifications,
                    ),
                    if (context
                        .read<GetNotificationLogCubit>()
                        .isFetching && context
                        .read<GetNotificationLogCubit>()
                        .hasMoreData)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                );
              } else {
                return const Center(child: CircularProgressIndicator());
                // return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }



}




class NotificationSection extends StatelessWidget {
  final String title;
  final int count;
  final List<Notifications> notifications;

  const NotificationSection({
    super.key,
    required this.title,
    required this.count,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_8),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: DimensHelper.dimens_16,
                  color: ColorHelper.blackColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_4),
                margin: const EdgeInsets.only(left: DimensHelper.dimens_10),
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(DimensHelper.dimens_8)),
                    border: Border.all(color: ColorHelper.secondaryColor)),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: DimensHelper.dimens_14,
                    color: ColorHelper.primaryColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ListView.separated(
          separatorBuilder: (context, i) => const SizedBox(height: DimensHelper.dimens_0,),
          itemCount: notifications.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final notification = notifications[index];
            var unRead = notification.isReaded ?? false;
            return NotificationItem(
              notification: notification.content ?? 'No content',
              time: timeAgo(notification.createdAt ?? 'Just now'),

              unRead: unRead,
            );
          },
        ),
      ],
    );
  }
}


class NotificationItem extends StatelessWidget {
  final String notification;
  final String time;
  final bool unRead;

  const NotificationItem({super.key,
    required this.notification,
    required this.time, required this.unRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_8),
      // decoration: BoxDecoration(
      color: unRead ? ColorHelper.whiteColor : ColorHelper.secondaryGreyColor,
      //   borderRadius: BorderRadius.circular(8),
      // ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customAssetImage(
              bgColor: ColorHelper.whiteColor,
              imgName: AppImages.appLogoIcons,
              height: context.globalSize.height / DimensHelper.dimens_20
          ),
          const SizedBox(width: DimensHelper.dimens_14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification,
                  style: const TextStyle(
                      color: ColorHelper.blackColor,
                      fontSize: FontHelper.size_14,
                      fontWeight: FontHelper.regular
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  time,
                  style: const TextStyle(
                      color: ColorHelper.greyIcon2Color,
                      fontSize: FontHelper.size_12,
                      fontWeight: FontHelper.regular
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


Widget noNotificationWidget() {
  return Padding(
    padding: const EdgeInsets.all(DimensHelper.dimens_30),
    child: Column(
      // mainAxisSize: MainAxisSize.min,
      // mainAxisAlignment: MainAxisAlignment.center,
      // crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        customAssetImage(imgName: AppImages.notificationImage),
        const Text(AppString.notFountNotification,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontHelper.medium2,
                fontSize: DimensHelper.dimens_20,
                color: ColorHelper.greyIcon2Color)),
      ],
    ),
  );
}


String timeAgo(dynamic createdAt) {
  if (createdAt == null) return 'Just now';

  DateTime date;
  if (createdAt is DateTime) {
    date = createdAt;
  } else if (createdAt is String) {
    try {
      date = DateTime.parse(createdAt);
    } catch (e) {
      return 'Invalid date';
    }
  } else {
    return 'Invalid date';
  }

  return timeago.format(date);
}
