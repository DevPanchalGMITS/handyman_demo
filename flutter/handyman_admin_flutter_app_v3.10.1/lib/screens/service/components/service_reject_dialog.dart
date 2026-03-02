import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/utils/colors.dart';
import 'package:handyman_admin_flutter/utils/images.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../../components/cached_image_widget.dart';
import '../../../main.dart';
import '../../../utils/common.dart';

class ServiceRejectDialog extends StatefulWidget {
  final void Function(String) onAccept;
  const ServiceRejectDialog({super.key, required this.onAccept});

  @override
  State<ServiceRejectDialog> createState() => _ServiceRejectDialogState();
}

class _ServiceRejectDialogState extends State<ServiceRejectDialog> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// Text Field Controller
  TextEditingController reasonCont = TextEditingController();

  /// FocusNodes
  FocusNode reasonFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      width: context.width(),
      color: context.cardColor,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CachedImageWidget(
              url: ic_circle_cancel,
              height: 56,
              width: 56,
            ),
            20.height,
            Text(
              locale.areYouSureRejectService.validate(),
              style: boldTextStyle(size: 16),
              textAlign: TextAlign.center,
            ),
            22.height,
            Container(
              width: context.width(),
              padding: EdgeInsets.all(16),
              decoration: boxDecorationWithRoundedCorners(
                backgroundColor: primaryColor.withValues(alpha: 0.1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(locale.provideTheReasonFor,
                      style: secondaryTextStyle(
                          size: 14, weight: FontWeight.w500)),
                  12.height,
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: locale.reason, style: boldTextStyle(size: 14)),
                        TextSpan(
                          text: "*",
                          style: boldTextStyle(color: redColor),
                        ),
                      ],
                    ),
                  ),
                  16.height,
                  AppTextField(
                    textFieldType: TextFieldType.MULTILINE,
                    maxLines: 3,
                    controller: reasonCont,
                    focus: reasonFocus,
                    errorThisFieldRequired: locale.thisFieldIsRequired,
                    decoration: inputDecoration(context,),
                  ),
                ],
              ),
            ),
            32.height,
            Row(
              children: [
                AppButton(
                  text: locale.cancel,
                  color:lightPrimaryColor,
                  textColor:textPrimaryColor,
                  onTap: () {
                    finish(context);
                  },
                ).expand(),
                16.width,
                AppButton(
                  text: locale.reject,
                  color: primaryColor,
                  textColor: Colors.white,
                  onTap:(){
                    widget.onAccept(reasonCont.text);
                  }
                ).expand(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}