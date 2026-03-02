import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/screens/service/service_detail_screen.dart';
import 'package:handyman_admin_flutter/screens/user/user_list_screen.dart';
import 'package:nb_utils/nb_utils.dart';

import '../components/app_widgets.dart';
import '../components/base_scaffold_widget.dart';
import '../components/empty_error_state_widget.dart';
import '../components/notification_widget.dart';
import '../main.dart';
import '../model/notification_list_response.dart';
import '../networks/rest_apis.dart';
import '../screens/booking/booking_detail_screen.dart';
import '../utils/constant.dart';
import '../utils/model_keys.dart';

class NotificationFragment extends StatefulWidget {
  @override
  NotificationScreenState createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationFragment> {
  late Future<List<NotificationData>> future;
  List<NotificationData> list = [];

  int page = 1;
  bool isLastPage = false;

  @override
  void initState() {
    super.initState();

    LiveStream().on(LIVESTREAM_UPDATE_NOTIFICATIONS, (p0) {
      appStore.setLoading(true);

      init(type: MARK_AS_READ);
      setState(() {});
    });
    init();
  }

  Future<void> init({String type = 'admin'}) async {
    future = getNotification(
      {NotificationKey.type: type},
      notificationList: list,
      lastPageCallback: (val) => isLastPage = val,
    );
  }

  Future<void> readNotification({String? id}) async {
    Map request = {CommonKeys.bookingId: id};

    //appStore.setLoading(true);

    await bookingDetail(request).then((value) {
      init();
    }).catchError((e) {
      log(e.toString());
    });

    //appStore.setLoading(false);
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  void dispose() {
    LiveStream().dispose(LIVESTREAM_UPDATE_NOTIFICATIONS);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: Navigator.canPop(context) ? locale.notifications : null,
      actions: [
        IconButton(
          icon: Icon(Icons.clear_all_rounded, color: Colors.white),
          onPressed: () async {
            showConfirmDialogCustom(
              context,
              onAccept: (_) async {
                appStore.setLoading(true);

                init(type: MARK_AS_READ);
                setState(() {});
              },
              primaryColor: context.primaryColor,
              negativeText: locale.no,
              positiveText: locale.yes,
              title: locale.areYouSureYou,
            );
          },
        ),
      ],
      child: SnapHelperWidget<List<NotificationData>>(
        initialData: cachedNotifications,
        future: future,
        loadingWidget: LoaderWidget(),
        onSuccess: (list) {
          return AnimatedListView(
            itemCount: list.length,
            shrinkWrap: true,
            listAnimationType: ListAnimationType.FadeIn,
            fadeInConfiguration: FadeInConfiguration(duration: 2.seconds),
            emptyWidget: NoDataWidget(
              title: locale.noNotifications,
              subTitle: locale.weLlNotifyYouOnce,
              imageWidget: EmptyStateWidget(),
            ),
            itemBuilder: (context, index) {
              NotificationData data = list[index];

              return GestureDetector(
                onTap: () async {
                  if (data.data!.type != ADD_WALLET && data.data!.type != UPDATE_WALLET && data.data!.type != WALLET_PAYOUT_TRANSFER && data.data!.type == PAYOUT) {
                    readNotification(id: data.data!.id.toString());
                  } else if (data.data!.notificationType.validate().contains(BOOKINGS)) {
                    readNotification(id: data.data!.id.toString());
                    CommonBookingDetailScreen(bookingId: data.data!.id).launch(context);
                  } else if (data.data!.notificationType.validate().contains(SERVICE)) {
                    readNotification(id: data.data!.id.toString());
                    ServiceDetailScreen(serviceId: data.data!.id,).launch(context);
                  }else if (data.data!.notificationType.validate().contains(USER_DETAIL)) {
                    UserListScreen().launch(context);
                  } else if (data.data!.notificationType.validate().contains(UPDATE_BOOKINGS)) {
                    readNotification(id: data.data!.id.toString());
                    CommonBookingDetailScreen(bookingId: data.data!.id).launch(context);
                  }else {
                    init();
                  }
                },
                child: NotificationWidget(data: data),
              );
            },
            onSwipeRefresh: () async {
              page = 1;

              init();
              setState(() {});

              return await 2.seconds.delay;
            },
          );
        },
        errorBuilder: (error) {
          return NoDataWidget(
            title: error,
            imageWidget: ErrorStateWidget(),
            retryText: locale.reload,
            onRetry: () {
              page = 1;
              appStore.setLoading(true);

              init();
              setState(() {});
            },
          );
        },
      ),
    );
  }
}