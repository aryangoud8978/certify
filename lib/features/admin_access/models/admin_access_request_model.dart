class AdminAccessRequestModel {
  const AdminAccessRequestModel({
    required this.organizationType,
    required this.organizationName,
    required this.officialEmail,
    required this.contactName,
    required this.phoneNumber,
  });

  final String organizationType;
  final String organizationName;
  final String officialEmail;
  final String contactName;
  final String phoneNumber;
}
