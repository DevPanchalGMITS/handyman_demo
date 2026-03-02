// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AppStore.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AppStore on _AppStore, Store {
  Computed<String>? _$userFullNameComputed;

  @override
  String get userFullName =>
      (_$userFullNameComputed ??= Computed<String>(() => super.userFullName,
              name: '_AppStore.userFullName'))
          .value;
  Computed<bool>? _$earningTypeCommissionComputed;

  @override
  bool get earningTypeCommission => (_$earningTypeCommissionComputed ??=
          Computed<bool>(() => super.earningTypeCommission,
              name: '_AppStore.earningTypeCommission'))
      .value;
  Computed<bool>? _$earningTypeSubscriptionComputed;

  @override
  bool get earningTypeSubscription => (_$earningTypeSubscriptionComputed ??=
          Computed<bool>(() => super.earningTypeSubscription,
              name: '_AppStore.earningTypeSubscription'))
      .value;

  late final _$isLoggedInAtom =
      Atom(name: '_AppStore.isLoggedIn', context: context);

  @override
  bool get isLoggedIn {
    _$isLoggedInAtom.reportRead();
    return super.isLoggedIn;
  }

  @override
  set isLoggedIn(bool value) {
    _$isLoggedInAtom.reportWrite(value, super.isLoggedIn, () {
      super.isLoggedIn = value;
    });
  }

  late final _$isDarkModeAtom =
      Atom(name: '_AppStore.isDarkMode', context: context);

  @override
  bool get isDarkMode {
    _$isDarkModeAtom.reportRead();
    return super.isDarkMode;
  }

  @override
  set isDarkMode(bool value) {
    _$isDarkModeAtom.reportWrite(value, super.isDarkMode, () {
      super.isDarkMode = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_AppStore.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$isRememberMeAtom =
      Atom(name: '_AppStore.isRememberMe', context: context);

  @override
  bool get isRememberMe {
    _$isRememberMeAtom.reportRead();
    return super.isRememberMe;
  }

  @override
  set isRememberMe(bool value) {
    _$isRememberMeAtom.reportWrite(value, super.isRememberMe, () {
      super.isRememberMe = value;
    });
  }

  late final _$isTesterAtom =
      Atom(name: '_AppStore.isTester', context: context);

  @override
  bool get isTester {
    _$isTesterAtom.reportRead();
    return super.isTester;
  }

  @override
  set isTester(bool value) {
    _$isTesterAtom.reportWrite(value, super.isTester, () {
      super.isTester = value;
    });
  }

  late final _$selectedLanguageCodeAtom =
      Atom(name: '_AppStore.selectedLanguageCode', context: context);

  @override
  String get selectedLanguageCode {
    _$selectedLanguageCodeAtom.reportRead();
    return super.selectedLanguageCode;
  }

  @override
  set selectedLanguageCode(String value) {
    _$selectedLanguageCodeAtom.reportWrite(value, super.selectedLanguageCode,
        () {
      super.selectedLanguageCode = value;
    });
  }

  late final _$userProfileImageAtom =
      Atom(name: '_AppStore.userProfileImage', context: context);

  @override
  String get userProfileImage {
    _$userProfileImageAtom.reportRead();
    return super.userProfileImage;
  }

  @override
  set userProfileImage(String value) {
    _$userProfileImageAtom.reportWrite(value, super.userProfileImage, () {
      super.userProfileImage = value;
    });
  }

  late final _$uIdAtom = Atom(name: '_AppStore.uId', context: context);

  @override
  String get uId {
    _$uIdAtom.reportRead();
    return super.uId;
  }

  @override
  set uId(String value) {
    _$uIdAtom.reportWrite(value, super.uId, () {
      super.uId = value;
    });
  }

  late final _$userFirstNameAtom =
      Atom(name: '_AppStore.userFirstName', context: context);

  @override
  String get userFirstName {
    _$userFirstNameAtom.reportRead();
    return super.userFirstName;
  }

  @override
  set userFirstName(String value) {
    _$userFirstNameAtom.reportWrite(value, super.userFirstName, () {
      super.userFirstName = value;
    });
  }

  late final _$userLastNameAtom =
      Atom(name: '_AppStore.userLastName', context: context);

  @override
  String get userLastName {
    _$userLastNameAtom.reportRead();
    return super.userLastName;
  }

  @override
  set userLastName(String value) {
    _$userLastNameAtom.reportWrite(value, super.userLastName, () {
      super.userLastName = value;
    });
  }

  late final _$userContactNumberAtom =
      Atom(name: '_AppStore.userContactNumber', context: context);

  @override
  String get userContactNumber {
    _$userContactNumberAtom.reportRead();
    return super.userContactNumber;
  }

  @override
  set userContactNumber(String value) {
    _$userContactNumberAtom.reportWrite(value, super.userContactNumber, () {
      super.userContactNumber = value;
    });
  }

  late final _$userEmailAtom =
      Atom(name: '_AppStore.userEmail', context: context);

  @override
  String get userEmail {
    _$userEmailAtom.reportRead();
    return super.userEmail;
  }

  @override
  set userEmail(String value) {
    _$userEmailAtom.reportWrite(value, super.userEmail, () {
      super.userEmail = value;
    });
  }

  late final _$userNameAtom =
      Atom(name: '_AppStore.userName', context: context);

  @override
  String get userName {
    _$userNameAtom.reportRead();
    return super.userName;
  }

  @override
  set userName(String value) {
    _$userNameAtom.reportWrite(value, super.userName, () {
      super.userName = value;
    });
  }

  late final _$tokenAtom = Atom(name: '_AppStore.token', context: context);

  @override
  String get token {
    _$tokenAtom.reportRead();
    return super.token;
  }

  @override
  set token(String value) {
    _$tokenAtom.reportWrite(value, super.token, () {
      super.token = value;
    });
  }

  late final _$countryIdAtom =
      Atom(name: '_AppStore.countryId', context: context);

  @override
  int get countryId {
    _$countryIdAtom.reportRead();
    return super.countryId;
  }

  @override
  set countryId(int value) {
    _$countryIdAtom.reportWrite(value, super.countryId, () {
      super.countryId = value;
    });
  }

  late final _$stateIdAtom = Atom(name: '_AppStore.stateId', context: context);

  @override
  int get stateId {
    _$stateIdAtom.reportRead();
    return super.stateId;
  }

  @override
  set stateId(int value) {
    _$stateIdAtom.reportWrite(value, super.stateId, () {
      super.stateId = value;
    });
  }

  late final _$cityIdAtom = Atom(name: '_AppStore.cityId', context: context);

  @override
  int get cityId {
    _$cityIdAtom.reportRead();
    return super.cityId;
  }

  @override
  set cityId(int value) {
    _$cityIdAtom.reportWrite(value, super.cityId, () {
      super.cityId = value;
    });
  }

  late final _$addressAtom = Atom(name: '_AppStore.address', context: context);

  @override
  String get address {
    _$addressAtom.reportRead();
    return super.address;
  }

  @override
  set address(String value) {
    _$addressAtom.reportWrite(value, super.address, () {
      super.address = value;
    });
  }

  late final _$designationAtom =
      Atom(name: '_AppStore.designation', context: context);

  @override
  String get designation {
    _$designationAtom.reportRead();
    return super.designation;
  }

  @override
  set designation(String value) {
    _$designationAtom.reportWrite(value, super.designation, () {
      super.designation = value;
    });
  }

  late final _$userIdAtom = Atom(name: '_AppStore.userId', context: context);

  @override
  int? get userId {
    _$userIdAtom.reportRead();
    return super.userId;
  }

  @override
  set userId(int? value) {
    _$userIdAtom.reportWrite(value, super.userId, () {
      super.userId = value;
    });
  }

  late final _$providerIdAtom =
      Atom(name: '_AppStore.providerId', context: context);

  @override
  int? get providerId {
    _$providerIdAtom.reportRead();
    return super.providerId;
  }

  @override
  set providerId(int? value) {
    _$providerIdAtom.reportWrite(value, super.providerId, () {
      super.providerId = value;
    });
  }

  late final _$serviceAddressIdAtom =
      Atom(name: '_AppStore.serviceAddressId', context: context);

  @override
  int get serviceAddressId {
    _$serviceAddressIdAtom.reportRead();
    return super.serviceAddressId;
  }

  @override
  set serviceAddressId(int value) {
    _$serviceAddressIdAtom.reportWrite(value, super.serviceAddressId, () {
      super.serviceAddressId = value;
    });
  }

  late final _$userTypeAtom =
      Atom(name: '_AppStore.userType', context: context);

  @override
  String get userType {
    _$userTypeAtom.reportRead();
    return super.userType;
  }

  @override
  set userType(String value) {
    _$userTypeAtom.reportWrite(value, super.userType, () {
      super.userType = value;
    });
  }

  late final _$createdAtAtom =
      Atom(name: '_AppStore.createdAt', context: context);

  @override
  String get createdAt {
    _$createdAtAtom.reportRead();
    return super.createdAt;
  }

  @override
  set createdAt(String value) {
    _$createdAtAtom.reportWrite(value, super.createdAt, () {
      super.createdAt = value;
    });
  }

  late final _$useMaterialYouThemeAtom =
      Atom(name: '_AppStore.useMaterialYouTheme', context: context);

  @override
  bool get useMaterialYouTheme {
    _$useMaterialYouThemeAtom.reportRead();
    return super.useMaterialYouTheme;
  }

  @override
  set useMaterialYouTheme(bool value) {
    _$useMaterialYouThemeAtom.reportWrite(value, super.useMaterialYouTheme, () {
      super.useMaterialYouTheme = value;
    });
  }

  late final _$selectedServiceListAtom =
      Atom(name: '_AppStore.selectedServiceList', context: context);

  @override
  List<ServiceData> get selectedServiceList {
    _$selectedServiceListAtom.reportRead();
    return super.selectedServiceList;
  }

  @override
  set selectedServiceList(List<ServiceData> value) {
    _$selectedServiceListAtom.reportWrite(value, super.selectedServiceList, () {
      super.selectedServiceList = value;
    });
  }

  late final _$isCategoryWisePackageServiceAtom =
      Atom(name: '_AppStore.isCategoryWisePackageService', context: context);

  @override
  bool get isCategoryWisePackageService {
    _$isCategoryWisePackageServiceAtom.reportRead();
    return super.isCategoryWisePackageService;
  }

  @override
  set isCategoryWisePackageService(bool value) {
    _$isCategoryWisePackageServiceAtom
        .reportWrite(value, super.isCategoryWisePackageService, () {
      super.isCategoryWisePackageService = value;
    });
  }

  late final _$notificationCountAtom =
      Atom(name: '_AppStore.notificationCount', context: context);

  @override
  num get notificationCount {
    _$notificationCountAtom.reportRead();
    return super.notificationCount;
  }

  @override
  set notificationCount(num value) {
    _$notificationCountAtom.reportWrite(value, super.notificationCount, () {
      super.notificationCount = value;
    });
  }

  late final _$earningTypeAtom =
      Atom(name: '_AppStore.earningType', context: context);

  @override
  String get earningType {
    _$earningTypeAtom.reportRead();
    return super.earningType;
  }

  @override
  set earningType(String value) {
    _$earningTypeAtom.reportWrite(value, super.earningType, () {
      super.earningType = value;
    });
  }

  late final _$expansionDynamicHeightAtom =
      Atom(name: '_AppStore.expansionDynamicHeight', context: context);

  @override
  double get expansionDynamicHeight {
    _$expansionDynamicHeightAtom.reportRead();
    return super.expansionDynamicHeight;
  }

  @override
  set expansionDynamicHeight(double value) {
    _$expansionDynamicHeightAtom
        .reportWrite(value, super.expansionDynamicHeight, () {
      super.expansionDynamicHeight = value;
    });
  }

  late final _$isHelpDeskFirstTimeAtom =
      Atom(name: '_AppStore.isHelpDeskFirstTime', context: context);

  @override
  bool get isHelpDeskFirstTime {
    _$isHelpDeskFirstTimeAtom.reportRead();
    return super.isHelpDeskFirstTime;
  }

  @override
  set isHelpDeskFirstTime(bool value) {
    _$isHelpDeskFirstTimeAtom.reportWrite(value, super.isHelpDeskFirstTime, () {
      super.isHelpDeskFirstTime = value;
    });
  }

  late final _$setIsHelpDeskFirstTimeAsyncAction =
      AsyncAction('_AppStore.setIsHelpDeskFirstTime', context: context);

  @override
  Future<void> setIsHelpDeskFirstTime(bool val) {
    return _$setIsHelpDeskFirstTimeAsyncAction
        .run(() => super.setIsHelpDeskFirstTime(val));
  }

  late final _$setEarningTypeAsyncAction =
      AsyncAction('_AppStore.setEarningType', context: context);

  @override
  Future<void> setEarningType(String val) {
    return _$setEarningTypeAsyncAction.run(() => super.setEarningType(val));
  }

  late final _$setNotificationCountAsyncAction =
      AsyncAction('_AppStore.setNotificationCount', context: context);

  @override
  Future<void> setNotificationCount(num val) {
    return _$setNotificationCountAsyncAction
        .run(() => super.setNotificationCount(val));
  }

  late final _$setTesterAsyncAction =
      AsyncAction('_AppStore.setTester', context: context);

  @override
  Future<void> setTester(bool val) {
    return _$setTesterAsyncAction.run(() => super.setTester(val));
  }

  late final _$addSelectedPackageServiceAsyncAction =
      AsyncAction('_AppStore.addSelectedPackageService', context: context);

  @override
  Future<void> addSelectedPackageService(ServiceData val) {
    return _$addSelectedPackageServiceAsyncAction
        .run(() => super.addSelectedPackageService(val));
  }

  late final _$addAllSelectedPackageServiceAsyncAction =
      AsyncAction('_AppStore.addAllSelectedPackageService', context: context);

  @override
  Future<void> addAllSelectedPackageService(List<ServiceData> val) {
    return _$addAllSelectedPackageServiceAsyncAction
        .run(() => super.addAllSelectedPackageService(val));
  }

  late final _$removeSelectedPackageServiceAsyncAction =
      AsyncAction('_AppStore.removeSelectedPackageService', context: context);

  @override
  Future<void> removeSelectedPackageService(ServiceData val) {
    return _$removeSelectedPackageServiceAsyncAction
        .run(() => super.removeSelectedPackageService(val));
  }

  late final _$setCategoryBasedPackageServiceAsyncAction =
      AsyncAction('_AppStore.setCategoryBasedPackageService', context: context);

  @override
  Future<void> setCategoryBasedPackageService(bool val) {
    return _$setCategoryBasedPackageServiceAsyncAction
        .run(() => super.setCategoryBasedPackageService(val));
  }

  late final _$setUserProfileAsyncAction =
      AsyncAction('_AppStore.setUserProfile', context: context);

  @override
  Future<void> setUserProfile(String val) {
    return _$setUserProfileAsyncAction.run(() => super.setUserProfile(val));
  }

  late final _$setTokenAsyncAction =
      AsyncAction('_AppStore.setToken', context: context);

  @override
  Future<void> setToken(String val) {
    return _$setTokenAsyncAction.run(() => super.setToken(val));
  }

  late final _$setCountryIdAsyncAction =
      AsyncAction('_AppStore.setCountryId', context: context);

  @override
  Future<void> setCountryId(int val) {
    return _$setCountryIdAsyncAction.run(() => super.setCountryId(val));
  }

  late final _$setStateIdAsyncAction =
      AsyncAction('_AppStore.setStateId', context: context);

  @override
  Future<void> setStateId(int val) {
    return _$setStateIdAsyncAction.run(() => super.setStateId(val));
  }

  late final _$setCityIdAsyncAction =
      AsyncAction('_AppStore.setCityId', context: context);

  @override
  Future<void> setCityId(int val) {
    return _$setCityIdAsyncAction.run(() => super.setCityId(val));
  }

  late final _$setUIdAsyncAction =
      AsyncAction('_AppStore.setUId', context: context);

  @override
  Future<void> setUId(String val) {
    return _$setUIdAsyncAction.run(() => super.setUId(val));
  }

  late final _$setUserIdAsyncAction =
      AsyncAction('_AppStore.setUserId', context: context);

  @override
  Future<void> setUserId(int val) {
    return _$setUserIdAsyncAction.run(() => super.setUserId(val));
  }

  late final _$setDesignationAsyncAction =
      AsyncAction('_AppStore.setDesignation', context: context);

  @override
  Future<void> setDesignation(String val) {
    return _$setDesignationAsyncAction.run(() => super.setDesignation(val));
  }

  late final _$setUserTypeAsyncAction =
      AsyncAction('_AppStore.setUserType', context: context);

  @override
  Future<void> setUserType(String val) {
    return _$setUserTypeAsyncAction.run(() => super.setUserType(val));
  }

  late final _$setCreatedAtAsyncAction =
      AsyncAction('_AppStore.setCreatedAt', context: context);

  @override
  Future<void> setCreatedAt(String val) {
    return _$setCreatedAtAsyncAction.run(() => super.setCreatedAt(val));
  }

  late final _$setProviderIdAsyncAction =
      AsyncAction('_AppStore.setProviderId', context: context);

  @override
  Future<void> setProviderId(int val) {
    return _$setProviderIdAsyncAction.run(() => super.setProviderId(val));
  }

  late final _$setServiceAddressIdAsyncAction =
      AsyncAction('_AppStore.setServiceAddressId', context: context);

  @override
  Future<void> setServiceAddressId(int val) {
    return _$setServiceAddressIdAsyncAction
        .run(() => super.setServiceAddressId(val));
  }

  late final _$setUserEmailAsyncAction =
      AsyncAction('_AppStore.setUserEmail', context: context);

  @override
  Future<void> setUserEmail(String val) {
    return _$setUserEmailAsyncAction.run(() => super.setUserEmail(val));
  }

  late final _$setAddressAsyncAction =
      AsyncAction('_AppStore.setAddress', context: context);

  @override
  Future<void> setAddress(String val) {
    return _$setAddressAsyncAction.run(() => super.setAddress(val));
  }

  late final _$setFirstNameAsyncAction =
      AsyncAction('_AppStore.setFirstName', context: context);

  @override
  Future<void> setFirstName(String val) {
    return _$setFirstNameAsyncAction.run(() => super.setFirstName(val));
  }

  late final _$setLastNameAsyncAction =
      AsyncAction('_AppStore.setLastName', context: context);

  @override
  Future<void> setLastName(String val) {
    return _$setLastNameAsyncAction.run(() => super.setLastName(val));
  }

  late final _$setContactNumberAsyncAction =
      AsyncAction('_AppStore.setContactNumber', context: context);

  @override
  Future<void> setContactNumber(String val) {
    return _$setContactNumberAsyncAction.run(() => super.setContactNumber(val));
  }

  late final _$setUserNameAsyncAction =
      AsyncAction('_AppStore.setUserName', context: context);

  @override
  Future<void> setUserName(String val) {
    return _$setUserNameAsyncAction.run(() => super.setUserName(val));
  }

  late final _$setLoggedInAsyncAction =
      AsyncAction('_AppStore.setLoggedIn', context: context);

  @override
  Future<void> setLoggedIn(bool val) {
    return _$setLoggedInAsyncAction.run(() => super.setLoggedIn(val));
  }

  late final _$setInitialAdCountAsyncAction =
      AsyncAction('_AppStore.setInitialAdCount', context: context);

  @override
  Future<void> setInitialAdCount(int val) {
    return _$setInitialAdCountAsyncAction
        .run(() => super.setInitialAdCount(val));
  }

  late final _$setDarkModeAsyncAction =
      AsyncAction('_AppStore.setDarkMode', context: context);

  @override
  Future<void> setDarkMode(bool val) {
    return _$setDarkModeAsyncAction.run(() => super.setDarkMode(val));
  }

  late final _$setLanguageAsyncAction =
      AsyncAction('_AppStore.setLanguage', context: context);

  @override
  Future<void> setLanguage(String val) {
    return _$setLanguageAsyncAction.run(() => super.setLanguage(val));
  }

  late final _$setUseMaterialYouThemeAsyncAction =
      AsyncAction('_AppStore.setUseMaterialYouTheme', context: context);

  @override
  Future<void> setUseMaterialYouTheme(bool val) {
    return _$setUseMaterialYouThemeAsyncAction
        .run(() => super.setUseMaterialYouTheme(val));
  }

  late final _$_AppStoreActionController =
      ActionController(name: '_AppStore', context: context);

  @override
  void setExpansionDynamicHeight(double val) {
    final _$actionInfo = _$_AppStoreActionController.startAction(
        name: '_AppStore.setExpansionDynamicHeight');
    try {
      return super.setExpansionDynamicHeight(val);
    } finally {
      _$_AppStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoading(bool val) {
    final _$actionInfo =
        _$_AppStoreActionController.startAction(name: '_AppStore.setLoading');
    try {
      return super.setLoading(val);
    } finally {
      _$_AppStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRemember(bool val) {
    final _$actionInfo =
        _$_AppStoreActionController.startAction(name: '_AppStore.setRemember');
    try {
      return super.setRemember(val);
    } finally {
      _$_AppStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoggedIn: ${isLoggedIn},
isDarkMode: ${isDarkMode},
isLoading: ${isLoading},
isRememberMe: ${isRememberMe},
isTester: ${isTester},
selectedLanguageCode: ${selectedLanguageCode},
userProfileImage: ${userProfileImage},
uId: ${uId},
userFirstName: ${userFirstName},
userLastName: ${userLastName},
userContactNumber: ${userContactNumber},
userEmail: ${userEmail},
userName: ${userName},
token: ${token},
countryId: ${countryId},
stateId: ${stateId},
cityId: ${cityId},
address: ${address},
designation: ${designation},
userId: ${userId},
providerId: ${providerId},
serviceAddressId: ${serviceAddressId},
userType: ${userType},
createdAt: ${createdAt},
useMaterialYouTheme: ${useMaterialYouTheme},
selectedServiceList: ${selectedServiceList},
isCategoryWisePackageService: ${isCategoryWisePackageService},
notificationCount: ${notificationCount},
earningType: ${earningType},
expansionDynamicHeight: ${expansionDynamicHeight},
isHelpDeskFirstTime: ${isHelpDeskFirstTime},
userFullName: ${userFullName},
earningTypeCommission: ${earningTypeCommission},
earningTypeSubscription: ${earningTypeSubscription}
    ''';
  }
}
