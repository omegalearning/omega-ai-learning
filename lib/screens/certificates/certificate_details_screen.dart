import 'package:flutter/material.dart';

import '../../models/certificate_model.dart';

class CertificateDetailsScreen extends StatelessWidget {
  final CertificateModel certificate;

  const CertificateDetailsScreen({
    super.key,
    required this.certificate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        title: const Text("Certificate"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.workspace_premium,
                size: 100,
                color: Colors.amber,
              ),
              const SizedBox(height: 20),
              const Text(
                "CERTIFICATE OF COMPLETION",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              Text(
                certificate.studentName,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Successfully completed\n${certificate.courseName}",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Text(
                "Certificate ID: ${certificate.certificateId}",
              ),
              const SizedBox(height: 10),
              Text(
                "Issue Date: ${certificate.issueDate}",
              ),
              const SizedBox(height: 25),
              const Chip(
                label: Text("Verified"),
                avatar: Icon(
                  Icons.verified,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}