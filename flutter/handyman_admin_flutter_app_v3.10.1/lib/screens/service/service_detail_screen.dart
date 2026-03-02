import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:handyman_admin_flutter/components/app_widgets.dart';
import 'package:handyman_admin_flutter/components/view_all_label_component.dart';
import 'package:handyman_admin_flutter/main.dart';
import 'package:handyman_admin_flutter/model/service_address_mapping_model.dart';
import 'package:handyman_admin_flutter/model/service_detail_response.dart';
import 'package:handyman_admin_flutter/model/service_model.dart';
import 'package:handyman_admin_flutter/model/user_data.dart';
import 'package:handyman_admin_flutter/networks/rest_apis.dart';
import 'package:handyman_admin_flutter/screens/review/rating_view_all_screen.dart';
import 'package:handyman_admin_flutter/screens/review/review_widget.dart';
import 'package:handyman_admin_flutter/screens/service/components/provider_detail_widget.dart';
import 'package:handyman_admin_flutter/screens/service/components/service_detail_header_component.dart';
import 'package:handyman_admin_flutter/screens/service/components/service_faq_widget.dart';
import 'package:handyman_admin_flutter/utils/common.dart';
import 'package:handyman_admin_flutter/utils/constant.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../utils/colors.dart';
import '../../utils/model_keys.dart';
import '../packages/components/package_component.dart';
import 'components/service_approve_dialog.dart';
import 'components/service_reject_dialog.dart';

class ServiceDetailScreen extends StatefulWidget {
  final int serviceId;
  final bool isRequest;

  ServiceDetailScreen({required this.serviceId, this.isRequest = false});

  @override
  _ServiceDetailScreenState createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> with TickerProviderStateMixin {
  Future<ServiceDetailResponse>? future;

  PageController pageController = PageController();

  int selectedAddressId = 0;
  int selectedBookingAddressId = -1;
  bool isUpdated = true;

  int currentPage = 1;

  @override
  void initState() {
    super.initState();
    init();
    setStatusBarColor(transparentColor, delayInMilliSeconds: 300.milliseconds.inMilliseconds);
  }

  void init() async {
    future = getServiceDetails(serviceId: widget.serviceId.validate());
  }

  //region service Status Request
  Future<void> serviceStatusRequest({required BuildContext context, required Map request}) async {
    appStore.setLoading(true);
    await handleServiceAction(request).then((res) {
      toast(res.message.validate());
      init();
      setState(() {});
    }).catchError((e) {
      toast(e.toString(), print: true);
    }).whenComplete(() => appStore.setLoading(false));
  }

  //endregion

  //region Widgets
  Widget availableWidget({required ServiceData data}) {
    if (data.serviceAddressMapping.validate().isEmpty) return Offstage();

    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(locale.availableAt, style: boldTextStyle(size: LABEL_TEXT_SIZE)),
          16.height,
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: List.generate(
              data.serviceAddressMapping.validate().length,
              (index) {
                ServiceAddressMapping value = data.serviceAddressMapping![index];

                if (value.providerAddressMapping == null) {
                  return Offstage();
                }

                bool isSelected = selectedAddressId == index;
                if (selectedBookingAddressId == -1) {
                  selectedBookingAddressId = data.serviceAddressMapping!.first.providerAddressId.validate();
                }
                return GestureDetector(
                  onTap: () {
                    selectedAddressId = index;
                    selectedBookingAddressId = value.providerAddressId.validate();
                    setState(() {});
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: boxDecorationDefault(color: isSelected ? primaryColor : context.cardColor),
                    child: Text(
                      '${value.providerAddressMapping!.address.validate()}',
                      style: primaryTextStyle(color: isSelected ? Colors.white : textPrimaryColorGlobal),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget providerWidget({required UserData data}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(locale.aboutProvider, style: boldTextStyle(size: LABEL_TEXT_SIZE)),
        16.height,
        BookingDetailProviderWidget(providerData: data),
      ],
    ).paddingAll(16);
  }

  Widget serviceFaqWidget({required List<ServiceFaq> data}) {
    if (data.isEmpty) return Offstage();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ViewAllLabel(label: locale.faqs, list: data),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: data.length,
            padding: EdgeInsets.zero,
            itemBuilder: (_, index) => ServiceFaqWidget(serviceFaq: data[index]),
          ),
          8.height,
        ],
      ),
    );
  }

  Widget reviewWidget({required List<RatingData> data, required ServiceDetailResponse serviceDetailResponse}) {
    return Column(
      children: [
        ViewAllLabel(
          label: '${locale.reviews} (${serviceDetailResponse.serviceDetail!.totalReview})',
          list: data,
          onTap: () async {
            await RatingViewAllScreen(serviceId: widget.serviceId).launch(context);
            setStatusBarColor(transparentColor);
          },
        ),
        8.height,
        data.isNotEmpty
            ? Wrap(
                children: List.generate(
                  data.length,
                  (index) => ReviewWidget(
                    data: data[index],
                  ),
                ),
              )
            : Text(locale.noReviewYet, style: secondaryTextStyle()).paddingBottom(16),
      ],
    ).paddingSymmetric(horizontal: 16);
  }

  //endregion

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    Widget buildBodyWidget(AsyncSnapshot<ServiceDetailResponse> snap) {
      if (snap.hasError) {
        return Text(snap.error.toString()).center();
      } else if (snap.hasData) {
        return RefreshIndicator(
          onRefresh: () async {
            init();
            setState(() {});
            return await 2.seconds.delay;
          },
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ServiceDetailHeaderComponent(
                      serviceDetail: snap.data!.serviceDetail!,
                      callBack: () async {
                        isUpdated = true;
                        init();
                        setState(() {});
                        return await 2.seconds.delay;
                      },
                    ),
                    if (snap.data!.serviceDetail!.isOnlineService)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          8.height,
                          Text(locale.serviceVisitType, style: boldTextStyle()),
                          8.height,
                          Text(locale.thisServiceIsOnlineRemote, style: secondaryTextStyle()),
                        ],
                      ).paddingAll(16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(locale.description, style: boldTextStyle(size: LABEL_TEXT_SIZE)),
                        8.height,
                        snap.data!.serviceDetail!.description.validate().isNotEmpty
                            ? ReadMoreText(snap.data!.serviceDetail!.description.validate(), style: secondaryTextStyle())
                            : Text(locale.noDescriptionAvailable, style: secondaryTextStyle()),
                      ],
                    ).paddingAll(16),
                    availableWidget(data: snap.data!.serviceDetail!),
                    PackageComponent(servicePackage: snap.data!.serviceDetail!.servicePackage.validate()),
                    providerWidget(data: snap.data!.provider!),
                    serviceFaqWidget(data: snap.data!.serviceFaq.validate()),
                    reviewWidget(data: snap.data!.ratingData!, serviceDetailResponse: snap.data!),
                    // Add the new text and button here
                    if (snap.data!.serviceDetail!.serviceRequestStatus == ServiceRequestKey.pending && snap.data!.serviceDetail!.deletedAt.validate().isEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppButton(
                            text: locale.approve,
                            width: double.infinity,
                            color: context.primaryColor,
                            textColor: Colors.white,
                            onTap: () {
                              showInDialog(
                                context,
                                insetPadding: EdgeInsets.symmetric(horizontal: 16),
                                builder: (context) => ServiceApproveDialog(onAccept: () {
                                  ifNotTester(context, () {
                                    finish(context);
                                    serviceStatusRequest(context: context, request: serviceReuestMap(requestStatus: ServiceRequestKey.approve, serviceId: snap.data!.serviceDetail!.id.validate()));
                                  });
                                }),
                                contentPadding: EdgeInsets.zero,
                              );
                            },
                          ).expand(),
                          16.width,
                          AppButton(
                            text: locale.reject,
                            width: double.infinity,
                            color: lightPrimaryColor,
                            textColor: textPrimaryColor,
                            onTap: () {
                              showInDialog(
                                context,
                                insetPadding: EdgeInsets.symmetric(horizontal: 16),
                                builder: (context) => ServiceRejectDialog(onAccept: (String reason) {
                                  ifNotTester(context, () {
                                    finish(context);
                                    serviceStatusRequest(
                                        context: context, request: serviceReuestMap(requestStatus: ServiceRequestKey.reject, reason: reason, serviceId: snap.data!.serviceDetail!.id.validate()));
                                  });
                                }),
                              );
                            },
                          ).expand(),
                        ],
                      ).paddingOnly(bottom: 16, left: 16, right: 16).visible(widget.isRequest && snap.data!.serviceDetail!.serviceRequestStatus == ServiceRequestKey.pending),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${locale.reason} :', style: boldTextStyle(size: LABEL_TEXT_SIZE, color: redColor)),
                        8.height,
                        Text(snap.data!.serviceDetail!.rejectReason.validate(), style: secondaryTextStyle()),
                        8.height,
                        if (snap.data!.serviceDetail!.serviceRequestStatus == ServiceRequestKey.reject && snap.data!.serviceDetail!.deletedAt.validate().isEmpty)
                          AppButton(
                            text: locale.delete,
                            width: context.width(),
                            color: tomato.withValues(alpha: (0.3)),
                            textColor: redColor,
                            onTap: () {
                              showConfirmDialogCustom(
                                context,
                                dialogType: DialogType.DELETE,
                                title: locale.doYouWantToDelete,
                                positiveText: locale.delete,
                                negativeText: locale.cancel,
                                onAccept: (_) {
                                  ifNotTester(context, () {
                                    serviceStatusRequest(context: context, request: serviceReuestMap(requestStatus: ServiceRequestKey.delete, serviceId: snap.data!.serviceDetail!.id.validate()));
                                  });
                                },
                              );
                            },
                          ),
                      ],
                    ).paddingAll(16).visible(widget.isRequest && snap.data!.serviceDetail!.serviceRequestStatus == ServiceRequestKey.reject),
                  ],
                ),
              ),
              Observer(builder: (_) => LoaderWidget().visible(appStore.isLoading)),
            ],
          ),
        );
      }
      return LoaderWidget().center();
    }

    return PopScope(
      canPop: false, // Prevent default pop behavior
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // Custom back action
          finish(context, isUpdated);
        }
      },

      child: FutureBuilder<ServiceDetailResponse>(
        future: future,
        builder: (context, snap) {
          return Scaffold(
            body: buildBodyWidget(snap),
          );
        },
      ),
    );
  }

  Map serviceReuestMap({required int serviceId, required String requestStatus, String? reason}) {
    Map request = {
      ServiceRequestKey.serviceId: serviceId.validate(),
      ServiceRequestKey.requestStatus: requestStatus.validate(),
      if (requestStatus == ServiceRequestKey.reject) ServiceRequestKey.rejectReason: reason.validate()
    };
    return request;
  }
}