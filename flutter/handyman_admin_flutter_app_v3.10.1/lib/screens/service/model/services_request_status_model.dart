enum ServiceListApprovalStatus {
  all,
  pending,
  approved,
  reject,
}

class ServicesRequestStatusModel {
  ServiceListApprovalStatus status;
  String name;

  ServicesRequestStatusModel({
    this.status = ServiceListApprovalStatus.all,
    this.name = "",
  });
}