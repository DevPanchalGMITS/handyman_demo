import '../../../model/attachment_model.dart';

class HelpDeskResponse {
  Pagination? pagination;
  List<HelpDeskListData>? data;

  HelpDeskResponse({this.pagination, this.data});

  factory HelpDeskResponse.fromJson(Map<String, dynamic> json) {
    return HelpDeskResponse(
      data: json["data"] != null ? (json['data'] as List).map((i) => HelpDeskListData.fromJson(i)).toList() : null,
      pagination: json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    return data;
  }
}

class HelpDeskListData {
  int? id;
  String? subject;
  int? employeeId;
  String? description;
  String? mode;
  String? contactNumber;
  String? email;
  String? createdAt;
  String? updatedAt;
  String? employeeName;
  String? employeeImage;
  String? status;
  String? userType;
  List<String>? helDeskAttachments;
  List<Attachments>? attachments;

  HelpDeskListData({
    this.id,
    this.subject,
    this.employeeId,
    this.description,
    this.mode,
    this.contactNumber,
    this.email,
    this.createdAt,
    this.updatedAt,
    this.employeeName,
    this.employeeImage,
    this.status,
    this.userType,
    this.helDeskAttachments,
    this.attachments,
  });

  HelpDeskListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subject = json['subject'];
    employeeId = json['employee_id'];
    description = json['description'];
    mode = json['mode'];
    contactNumber = json['contact_number'];
    email = json['email'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    employeeName = json['employee_name'];
    employeeImage = json['employee_image'];
    status = json['status'];
    userType = json['user_type'];
    helDeskAttachments = json['attachments'] != null ? new List<String>.from(json['attachments']) : null;
    attachments = json['attachments_array'] != null ? (json['attachments_array'] as List).map((i) => Attachments.fromJson(i)).toList() : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['subject'] = this.subject;
    data['employee_id'] = this.employeeId;
    data['description'] = this.description;
    data['mode'] = this.mode;
    data['contact_number'] = this.contactNumber;
    data['email'] = this.email;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['employee_name'] = this.employeeName;
    data['employee_image'] = this.employeeImage;
    data['status'] = this.status;
    data['user_type'] = this.userType;
    if (this.helDeskAttachments != null) {
      data['attachments'] = this.helDeskAttachments;
    }
    if (this.attachments != null) {
      data['attachments_array'] = this.attachments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Pagination {
  int totalItems;
  int perPage;
  int currentPage;
  int totalPages;
  int from;
  int to;
  dynamic nextPage;
  dynamic previousPage;

  Pagination({
    this.totalItems = -1,
    this.perPage = -1,
    this.currentPage = -1,
    this.totalPages = -1,
    this.from = -1,
    this.to = -1,
    this.nextPage,
    this.previousPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalItems: json['total_items'] is int ? json['total_items'] : -1,
      perPage: json['per_page'] is int ? json['per_page'] : -1,
      currentPage: json['currentPage'] is int ? json['currentPage'] : -1,
      totalPages: json['totalPages'] is int ? json['totalPages'] : -1,
      from: json['from'] is int ? json['from'] : -1,
      to: json['to'] is int ? json['to'] : -1,
      nextPage: json['next_page'],
      previousPage: json['previous_page'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_items': totalItems,
      'per_page': perPage,
      'currentPage': currentPage,
      'totalPages': totalPages,
      'from': from,
      'to': to,
      'next_page': nextPage,
      'previous_page': previousPage,
    };
  }
}
