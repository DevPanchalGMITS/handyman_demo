import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/utils/colors.dart';
import 'package:handyman_admin_flutter/utils/images.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../components/cached_image_widget.dart';
import '../../../main.dart';

class ServiceApproveDialog extends StatelessWidget {
  final Function onAccept;
  const ServiceApproveDialog(
      {super.key, required this.onAccept});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      width: context.width(),
      decoration: boxDecorationDefault(
        color: context.cardColor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          16.height,
          CachedImageWidget(
            url: ic_confirm_check,
            height: 56,
            width: 56,
          ),
          30.height,
          Text(
            locale.areYouSureApproveService,
            style: boldTextStyle(size: 18),
            textAlign: TextAlign.center,
          ),
          16.height,
          Row(
            children: [
              AppButton(
                text: locale.cancel,
                color: lightPrimaryColor,
                textColor: textPrimaryColor,
                onTap: () {
                  finish(context);
                },
              ).expand(),
              16.width,
              AppButton(
                text: locale.approve,
                color: primaryColor,
                textColor: Colors.white,
                onTap: onAccept,
              ).expand(),
            ],
          ),
        ],
      ),
    );
  }
}