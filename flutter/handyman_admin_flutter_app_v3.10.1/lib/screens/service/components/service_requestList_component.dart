import 'package:flutter/material.dart';
import 'package:handyman_admin_flutter/components/empty_error_state_widget.dart';
import 'package:handyman_admin_flutter/components/view_all_label_component.dart';
import 'package:handyman_admin_flutter/main.dart';
import 'package:handyman_admin_flutter/model/service_model.dart';
import 'package:handyman_admin_flutter/networks/rest_apis.dart';
import 'package:handyman_admin_flutter/screens/service/components/service_widget.dart';
import 'package:handyman_admin_flutter/screens/service/service_detail_screen.dart';
import 'package:handyman_admin_flutter/screens/service/service_request_list_screen.dart';
import 'package:nb_utils/nb_utils.dart';

class ServiceRequestlistComponent extends StatefulWidget {
  final int? categoryId;
  final String categoryName;

  final bool pickService;
  final bool allowMultipleSelection;

  ServiceRequestlistComponent({
    this.categoryId,
    this.categoryName = '',
    this.pickService = false,
    this.allowMultipleSelection = false,
  });

  @override
  ServiceRequestlistComponentState createState() => ServiceRequestlistComponentState();
}

class ServiceRequestlistComponentState extends State<ServiceRequestlistComponent> {
  Future<List<ServiceData>>? future;

  TextEditingController searchCont = TextEditingController();

  List<ServiceData> serviceList = [];

  int currentPage = 1;
  bool isLastPage = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    future = getSearchList(
      currentPage,
      search: searchCont.text,
      serviceList: serviceList,
      callback: (res) {
        isLastPage = res;
      },
    );
  }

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

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ViewAllLabel(
          label: locale.serviceRequestList,
          onTap: () {
            ServiceRequestListScreen().launch(context);
          },
        ).paddingSymmetric(horizontal: 16),
        Row(
          children: [
            SnapHelperWidget<List<ServiceData>>(
              future: future,
              onSuccess: (serviceList) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(serviceList.length, (index) {
                      if (widget.allowMultipleSelection) {
                        return Container(
                          margin: EdgeInsets.only(right: 16),
                          child: SettingItemWidget(
                            title: serviceList[index].name.validate(),
                            onTap: () {
                              serviceList[index].isSelected = !serviceList[index].isSelected;
                              setState(() {});
                            },
                            trailing: serviceList[index].isSelected ? Icon(Icons.check) : null,
                          ),
                        );
                      } else {
                        return Container(
                          margin: EdgeInsets.only(right: 16),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: ServiceComponent(
                              data: serviceList[index],
                              changeList: true,
                              width: 250,
                              isRequest: true,
                              serviceRequest: (context, request) {
                                serviceStatusRequest(context: context, request: request);
                              },
                            ).onTap(() async {
                              hideKeyboard(context);
                              if (widget.pickService) {
                                if (serviceList[index].deletedAt.validate().isEmpty) {
                                  finish(context, [serviceList[index]]);
                                } else {
                                  toast(locale.thisServiceIsNotAvailable);
                                }
                              } else {
                                bool? res = await ServiceDetailScreen(
                                  isRequest: true,
                                  serviceId: serviceList[index].id.validate(),
                                ).launch(context);

                                if (res ?? false) {
                                  currentPage = 1;
                                  appStore.setLoading(false);
                                  init();
                                  setState(() {});
                                }
                              }
                            }),
                          ),
                        );
                      }
                    }),
                  ),
                );
              },
              errorBuilder: (error) {
                return NoDataWidget(
                  title: error,
                  imageWidget: ErrorStateWidget(),
                  retryText: locale.reload,
                  onRetry: () {
                    currentPage = 1;
                    appStore.setLoading(true);

                    init();
                    setState(() {});
                  },
                );
              },
            ).expand(),
          ],
        ),
      ],
    );
  }
}