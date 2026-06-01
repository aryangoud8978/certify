import 'package:cloud_firestore/cloud_firestore.dart';

class CertificateModel {
  final String certificateId;
  final String studentUid;
  final String studentName;
  final String certificateName;
  final String issuer;
  final String issueDate;
  final String fileUrl;
  final String fileType;
  final String status;
  final Timestamp createdAt;

  const CertificateModel({
    required this.certificateId,
    required this.studentUid,
    required this.studentName,
    required this.certificateName,
    required this.issuer,
    required this.issueDate,
    required this.fileUrl,
    required this.fileType,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'certificateId': certificateId,
      'studentUid': studentUid,
      'studentName': studentName,
      'certificateName': certificateName,
      'issuer': issuer,
      'issueDate': issueDate,
      'fileUrl': fileUrl,
      'fileType': fileType,
      'status': status,
      'createdAt': createdAt,
    };
  }

  factory CertificateModel.fromMap(
      Map<String, dynamic> map,
      ) {
    return CertificateModel(
      certificateId: map['certificateId'] ?? '',
      studentUid: map['studentUid'] ?? '',
      studentName: map['studentName'] ?? '',
      certificateName: map['certificateName'] ?? '',
      issuer: map['issuer'] ?? '',
      issueDate: map['issueDate'] ?? '',
      fileUrl: map['fileUrl'] ?? '',
      fileType: map['fileType'] ?? '',
      status: map['status'] ?? '',
      createdAt:
      map['createdAt'] ?? Timestamp.now(),
    );
  }
}