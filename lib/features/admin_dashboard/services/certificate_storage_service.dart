import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

class CertificateStorageService {
  CertificateStorageService();

  final SupabaseClient _supabase =
      Supabase.instance.client;

  Future<String> uploadCertificate({
    required File file,
    required String fileName,
  }) async {
    final path =
        '${DateTime.now().millisecondsSinceEpoch}_$fileName';

    await _supabase.storage
        .from('certificates')
        .upload(
      path,
      file,
      fileOptions: const FileOptions(
        upsert: true,
      ),
    );

    return _supabase.storage
        .from('certificates')
        .getPublicUrl(path);
  }
}