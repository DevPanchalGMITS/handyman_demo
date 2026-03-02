import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:handyman_admin_flutter/utils/extensions/string_extension.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../components/app_widgets.dart';
import '../../components/base_scaffold_widget.dart';
import '../../components/cached_image_widget.dart';
import '../../components/chat_gpt_loader.dart';
import '../../components/custom_image_picker.dart';
import '../../main.dart';
import '../../model/user_data.dart';
import '../../utils/colors.dart';
import '../../utils/common.dart';
import '../../utils/constant.dart';
import '../../utils/images.dart';
import '../../utils/model_keys.dart';
import '../user/user_list_screen.dart';
import 'help_desk_repository.dart';

class AddHelpDeskScreen extends StatefulWidget {
  final Function(bool) callback;

  AddHelpDeskScreen({required this.callback});

  @override
  _AddHelpDeskScreenState createState() => _AddHelpDeskScreenState();
}

class _AddHelpDeskScreenState extends State<AddHelpDeskScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  UniqueKey uniqueKey = UniqueKey();

  List<File> imageFiles = [];

  TextEditingController subjectCont = TextEditingController();
  TextEditingController emailCont = TextEditingController();
  TextEditingController contactNumberCont = TextEditingController();
  TextEditingController descriptionCont = TextEditingController();

  FocusNode subjectFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  FocusNode contactNumberFocus = FocusNode();
  FocusNode descriptionFocus = FocusNode();

  UserData? selectedUser;

  int? selectedUserId;

  String selectedModeType = MODE_EMAIL;

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  //region Add Blog
  Future<void> checkValidation() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      hideKeyboard(context);

      if (selectedUser == null) {
        toast(locale.pleaseSelectAUser);
      } else {
        Map<String, dynamic> req = {
          HelpDeskKey.subject: subjectCont.text,
          HelpDeskKey.employeeId: selectedUserId,
          HelpDeskKey.mode: selectedModeType,
          HelpDeskKey.email: emailCont.text,
          HelpDeskKey.contactNumber: contactNumberCont.text,
          HelpDeskKey.description: descriptionCont.text,
        };

        log("Save Help Desk Query Request: $req");
        saveHelpDeskMultiPart(value: req, imageFile: imageFiles.where((element) => !element.path.contains('http')).toList()).then((value) {
          widget.callback.call(true);
        }).catchError((e) {
          toast(e.toString());
        });
      }
    }
  }

  //endregion

  // Pick a User
  void pickUser() async {
    UserData? user = await UserListScreen(title: locale.selectUser, isUserListAll: 'all', pickUser: true).launch(context);

    if (user != null) {
      selectedUser = user;
      selectedUserId = user.id.validate();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBarTitle: locale.helpDesk,
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(locale.subject, style: boldTextStyle(size: LABEL_TEXT_SIZE)),
                        8.height,
                        AppTextField(
                          controller: subjectCont,
                          focus: subjectFocus,
                          nextFocus: descriptionFocus,
                          textFieldType: TextFieldType.NAME,
                          decoration: inputDecoration(
                            context,
                            hintText: locale.eGDamagedFurniture,
                          ),
                          suffix: ic_document.iconImage(size: 10).paddingAll(14),
                        ),
                        16.height,
                        GestureDetector(
                          onTap: () {
                            pickUser();
                          },
                          child: Container(
                            decoration: boxDecorationDefault(color: context.cardColor, borderRadius: radius()),
                            padding: EdgeInsets.only(
                              top: selectedUser != null ? 16 : 0,
                              bottom: selectedUser != null ? 16 : 0,
                              left: selectedUser != null ? 16 : 0,
                              right: 4,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if (selectedUser != null)
                                  GestureDetector(
                                    onTap: () {
                                      hideKeyboard(context);
                                      pickUser();
                                    },
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(locale.selectedUser, style: secondaryTextStyle()).paddingOnly(bottom: 8),
                                        Row(
                                          children: [
                                            CachedImageWidget(
                                              url: selectedUser!.profileImage.validate(),
                                              height: 24,
                                              circle: true,
                                              fit: BoxFit.cover,
                                            ),
                                            8.width,
                                            Text(
                                              selectedUser!.displayName.validate(),
                                              style: primaryTextStyle(size: 12),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ).expand(),
                                if (selectedUser != null)
                                  IconButton(
                                    onPressed: () {
                                      selectedUser = null;
                                      setState(() {});
                                    },
                                    icon: Icon(Icons.close),
                                  )
                                else
                                  TextButton(
                                    onPressed: () async {
                                      pickUser();
                                    },
                                    child: Text(locale.selectUser),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        16.height,
                        DropdownButtonFormField<String>(
                          items: [
                            DropdownMenuItem(
                              child: Text(locale.email, style: primaryTextStyle()),
                              value: MODE_EMAIL,
                            ),
                            DropdownMenuItem(
                              child: Text(locale.phone, style: primaryTextStyle()),
                              value: MODE_PHONE,
                            ),
                            DropdownMenuItem(
                              child: Text(locale.other, style: primaryTextStyle()),
                              value: MODE_OTHER,
                            ),
                          ],
                          dropdownColor: context.cardColor,
                          decoration: inputDecoration(context, hint: locale.selectMode),
                          value: selectedModeType,
                          validator: (value) {
                            if (value == null) return errorThisFieldRequired;
                            return null;
                          },
                          onChanged: (c) {
                            hideKeyboard(context);
                            selectedModeType = c.validate();
                          },
                        ),
                        16.height,
                        AppTextField(
                          controller: emailCont,
                          focus: emailFocus,
                          nextFocus: contactNumberFocus,
                          textFieldType: TextFieldType.EMAIL_ENHANCED,
                          isValidationRequired: false,
                          decoration: inputDecoration(context, hint: locale.emailAddress),
                          suffix: ic_message.iconImage(size: 10).paddingAll(14),
                        ),
                        16.height,
                        AppTextField(
                          textFieldType: isAndroid ? TextFieldType.PHONE : TextFieldType.NAME,
                          controller: contactNumberCont,
                          focus: contactNumberFocus,
                          maxLength: 15,
                          buildCounter: (_, {required int currentLength, required bool isFocused, required int? maxLength}) {
                            return Offstage();
                          },
                          nextFocus: descriptionFocus,
                          isValidationRequired: false,
                          decoration: inputDecoration(context, hint: locale.contactNumber),
                          suffix: calling.iconImage(size: 10).paddingAll(14),
                        ),
                        16.height,
                        Text(locale.description, style: boldTextStyle(size: LABEL_TEXT_SIZE)),
                        8.height,
                        AppTextField(
                          textFieldType: TextFieldType.MULTILINE,
                          controller: descriptionCont,
                          focus: descriptionFocus,
                          maxLines: 10,
                          minLines: 3,
                          enableChatGPT: appConfigurationStore.chatGPTStatus,
                          promptFieldInputDecorationChatGPT: inputDecoration(context).copyWith(
                            hintText: locale.writeHere,
                            fillColor: context.scaffoldBackgroundColor,
                            filled: true,
                            hintStyle: primaryTextStyle(),
                          ),
                          testWithoutKeyChatGPT: appConfigurationStore.testWithoutKey,
                          loaderWidgetForChatGPT: const ChatGPTLoadingWidget(),
                          decoration: inputDecoration(
                            context,
                            hintText: locale.eGDuringTheService,
                          ),
                        ),
                        16.height,
                        CustomImagePicker(
                          key: uniqueKey,
                          isMultipleImages: false,
                          onRemoveClick: (value) {
                            showConfirmDialogCustom(
                              context,
                              dialogType: DialogType.DELETE,
                              positiveText: locale.delete,
                              negativeText: locale.cancel,
                              onAccept: (p0) {
                                imageFiles.removeWhere((element) => element.path == value);
                                setState(() {});
                              },
                            );
                          },
                          onFileSelected: (List<File> files) async {
                            imageFiles = files;
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Observer(
                builder: (_) => AppButton(
                  margin: EdgeInsets.only(left: 16, bottom: 16, right: 16),
                  text: locale.btnSubmit,
                  height: 40,
                  color: appStore.isLoading ? primaryColor.withValues(alpha: (0.5)) : primaryColor,
                  textStyle: boldTextStyle(color: white),
                  width: context.width() - context.navigationBarHeight,
                  onTap: appStore.isLoading
                      ? () {}
                      : () {
                          checkValidation();
                        },
                ),
              ),
            ],
          ),
          Observer(builder: (_) => LoaderWidget().center().visible(appStore.isLoading)),
        ],
      ),
    );
  }
}