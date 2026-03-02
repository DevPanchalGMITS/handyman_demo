import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/components/cached_image_widget.dart';
import 'package:handyman_admin_flutter/components/image_border_component.dart';
import 'package:handyman_admin_flutter/components/price_widget.dart';
import 'package:handyman_admin_flutter/main.dart';
import 'package:handyman_admin_flutter/model/service_model.dart';
import 'package:handyman_admin_flutter/utils/colors.dart';
import 'package:handyman_admin_flutter/utils/constant.dart';
import 'package:handyman_admin_flutter/utils/extensions/color_extension.dart';
import 'package:handyman_admin_flutter/utils/extensions/string_extension.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../utils/common.dart';
import '../../../utils/model_keys.dart';
import 'service_approve_dialog.dart';
import 'service_reject_dialog.dart';

class ServiceComponent extends StatelessWidget {
  final ServiceData data;
  final bool changeList;
  final double width;
  final bool isRequest;
  final Function(BuildContext, Map)? serviceRequest;
  final Function(ServiceData)? onStatusUpdate;

  final bool showApprovalStatus;

  ServiceComponent({
    required this.data,
    required this.width,
    required this.changeList,
    this.isRequest = false,
    this.serviceRequest,
    this.onStatusUpdate,
    this.showApprovalStatus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: data.deletedAt.validate().isEmpty ? 1 : 0.4,
      child: Container(
        decoration: boxDecorationWithRoundedCorners(
          borderRadius: radius(),
          backgroundColor: appStore.isDarkMode ? cardDarkColor : cardColor,
        ),
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 170,
              width: context.width(),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CachedImageWidget(
                    url: data.imageAttachments.validate().isNotEmpty ? data.imageAttachments!.first.validate() : "",
                    fit: BoxFit.cover,
                    height: 140,
                    width: context.width(),
                  ).cornerRadiusWithClipRRectOnly(topRight: defaultRadius.toInt(), topLeft: defaultRadius.toInt()),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Wrap(
                      spacing: 8,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                          constraints: BoxConstraints(maxWidth: showApprovalStatus ? context.width() * 0.20 : context.width() * 0.3),
                          decoration: boxDecorationWithShadow(
                            backgroundColor: context.cardColor.withValues(alpha: 0.9),
                            borderRadius: radius(24),
                          ),
                          child: Marquee(
                            directionMarguee: DirectionMarguee.oneDirection,
                            child: Text(
                              "${data.subCategoryName.validate().isNotEmpty ? data.subCategoryName.validate() : data.categoryName.validate()}".toUpperCase(),
                              style: boldTextStyle(color: appStore.isDarkMode ? white : primaryColor, size: 12),
                            ).paddingSymmetric(horizontal: 8, vertical: 4),
                          ),
                        ),
                        if (showApprovalStatus)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                            constraints: BoxConstraints(maxWidth: context.width() * 0.3),
                            decoration: boxDecorationDefault(
                              color: data.serviceRequestStatus.validate().getServiceApprovalStatusColor,
                              borderRadius: radius(24),
                            ),
                            child: Marquee(
                              directionMarguee: DirectionMarguee.oneDirection,
                              child: Text(
                                data.serviceRequestStatus.validate().toServiceApprovalStatusText,
                                style: boldTextStyle(color: white, size: 12),
                              ).paddingSymmetric(horizontal: 8, vertical: 4),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (data.isOnlineService)
                    Positioned(
                      top: 20,
                      right: 12,
                      child: Icon(Icons.circle, color: Colors.green, size: 12),
                    ),
                  Positioned(
                    bottom: 16,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: boxDecorationWithShadow(
                        backgroundColor: primaryColor,
                        borderRadius: radius(24),
                        border: Border.all(color: context.cardColor, width: 2),
                      ),
                      child: PriceWidget(
                        price: data.price.validate(),
                        isHourlyService: data.type.validate() == SERVICE_TYPE_HOURLY,
                        color: Colors.white,
                        hourlyTextColor: Colors.white,
                        size: 14,
                        isFreeService: data.isFreeService,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Marquee(
                  directionMarguee: DirectionMarguee.oneDirection,
                  child: Text(data.name.validate(), style: boldTextStyle(size: 14)).paddingSymmetric(horizontal: 16),
                ),
                Row(
                  children: [
                    ImageBorder(src: data.providerImage.validate(), height: 30),
                    8.width,
                    Text(
                      data.providerName.validate(),
                      style: secondaryTextStyle(size: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ).expand(),
                  ],
                ).paddingOnly(left: 16, right: 16, top: 8, bottom: 8),
                if (data.serviceRequestStatus != ServiceRequestKey.approve && data.deletedAt.validate().isEmpty)
                  AnimatedWrap(
                    direction: changeList ? Axis.horizontal : Axis.vertical,
                    spacing: changeList ? 16 : 8,
                    runSpacing: 8.0,
                    scaleConfiguration: ScaleConfiguration(duration: 400.milliseconds, delay: 50.milliseconds),
                    listAnimationType: ListAnimationType.Scale,
                    alignment: changeList ? WrapAlignment.spaceBetween : WrapAlignment.start,
                    children: [
                      Column(
                        spacing: 8,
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
                                    serviceRequest!(context, serviceReuestMap(requestStatus: ServiceRequestKey.approve, serviceId: data.id.validate()));
                                  });
                                }),
                                contentPadding: EdgeInsets.zero,
                              );
                            },
                          ),
                          AppButton(
                            text: locale.reject,
                            width: double.infinity,
                            color: lightPrimaryColor,
                            textColor: textPrimaryColor,
                            onTap: () {
                              showInDialog(
                                backgroundColor: context.cardColor,
                                context,
                                insetPadding: EdgeInsets.symmetric(horizontal: 16),
                                builder: (context) => ServiceRejectDialog(onAccept: (String reason) {
                                  ifNotTester(context, () {
                                    finish(context);
                                    serviceRequest!(context, serviceReuestMap(requestStatus: ServiceRequestKey.reject, serviceId: data.id.validate(), reason: reason.validate()));
                                  });
                                }),
                              );
                            },
                          ),
                        ],
                      )
                    ],
                  ).paddingOnly(bottom: 16, left: 16, right: 16).visible(isRequest && data.serviceRequestStatus == ServiceRequestKey.pending),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${locale.reason} :', style: boldTextStyle(size: LABEL_TEXT_SIZE, color: redColor)),
                    8.height,
                    Text(
                      data.rejectReason.validate(),
                      style: secondaryTextStyle(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    8.height,
                    if (data.serviceRequestStatus == ServiceRequestKey.reject && data.deletedAt.validate().isEmpty)
                      AppButton(
                        text: locale.delete,
                        width: context.width(),
                        color: tomato.withValues(alpha: 0.3),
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
                                serviceRequest!(context, serviceReuestMap(requestStatus: ServiceRequestKey.delete, serviceId: data.id.validate()));
                              });
                            },
                          );
                        },
                      )
                  ],
                ).paddingOnly(bottom: 16, left: 16, right: 16).visible(isRequest && data.serviceRequestStatus == ServiceRequestKey.reject),
              ],
            ),
          ],
        ),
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