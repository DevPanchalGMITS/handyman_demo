import 'dart:io';

import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/generated/assets.dart';
import 'package:handyman_admin_flutter/main.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:url_launcher/url_launcher.dart';

import '../configs.dart';
import '../utils/app_configuration.dart';
import '../utils/colors.dart';
import '../utils/common.dart';

class NewUpdateDialog extends StatelessWidget {
  final bool canClose;

  const NewUpdateDialog({super.key, this.canClose = true});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: [
        Container(
          width: context.width() - 16,
          constraints: BoxConstraints(maxHeight: context.height() * 0.6),
          child: AnimatedScrollView(
            listAnimationType: ListAnimationType.FadeIn,
            children: [
              60.height,
              Text(locale.lblNewUpdate, style: boldTextStyle(size: 18)),
              8.height,
              Text(
                '${locale.lblAnUpdateTo} $APP_NAME ${locale.isAvailableGoTo}',
                style: secondaryTextStyle(),
                textAlign: TextAlign.left,
              ),
              24.height,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppButton(
                    text: canClose ? locale.later : locale.closeApp,
                    textStyle: boldTextStyle(color: primaryColor, size: 14),
                    shapeBorder: RoundedRectangleBorder(borderRadius: radius(), side: BorderSide(color: primaryColor)),
                    elevation: 0,
                    onTap: () async {
                      if (canClose) {
                        finish(context);
                      } else {
                        exit(0);
                      }
                    },
                  ).expand(),
                  32.width,
                  AppButton(
                    text: locale.lblUpdate,
                    textStyle: boldTextStyle(color: Colors.white),
                    shapeBorder: RoundedRectangleBorder(borderRadius: radius()),
                    color: primaryColor,
                    elevation: 0,
                    onTap: () async {
                      getPackageName().then((value) async {
                        if (isAndroid) {
                          String url = getStringAsync(ADMIN_APP_PLAY_STORE_URL);
                          if (url.isEmpty) {
                            url = '${getSocialMediaLink(LinkProvider.PLAY_STORE)}$value';
                          }

                          commonLaunchUrl(
                            url,
                            launchMode: LaunchMode.externalApplication,
                          );
                        } else if (isIOS && getStringAsync(ADMIN_APP_APPSTORE_URL).isNotEmpty) {
                          await launchUrl(Uri.parse(getStringAsync(ADMIN_APP_APPSTORE_URL)));
                        }

                        if (canClose) {
                          finish(context);
                        } else {
                          exit(0);
                        }
                      });
                    },
                  ).expand(),
                ],
              ),
            ],
          ).paddingSymmetric(horizontal: 16, vertical: 24),
        ),
        Positioned(
          top: -42,
          child: Image.asset(Assets.imagesForceUpdate, height: 100, width: 100, fit: BoxFit.cover),
        ),
      ],
    );
  }
}
