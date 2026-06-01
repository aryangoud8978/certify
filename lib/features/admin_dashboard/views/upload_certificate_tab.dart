import 'package:flutter/material.dart';

class UploadCertificateTab extends StatelessWidget {
  const UploadCertificateTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Certificate'),
      ),
      body: const Center(
        child: Text(
          'Certificate Upload Coming Next',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}