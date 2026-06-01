import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/certificate_model.dart';

class CertificateService {
  CertificateService();

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<Map<String, dynamic>?> getStudentByEmail(
      String email,
      ) async {
    final query = await _firestore
        .collection('users')
        .where(
      'email',
      isEqualTo: email.trim(),
    )
        .limit(1)
        .get();

    if (query.docs.isEmpty) {
      return null;
    }

    return query.docs.first.data();
  }

  Future<void> saveCertificate(
      CertificateModel certificate,
      ) async {
    await _firestore
        .collection('certificates')
        .doc(certificate.certificateId)
        .set(
      certificate.toMap(),
    );
  }

  Future<String> generateCertificateId() async {
    return DateTime.now()
        .millisecondsSinceEpoch
        .toString();
  }
}