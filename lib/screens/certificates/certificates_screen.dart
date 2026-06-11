import 'package:flutter/material.dart';

import '../../models/certificate_model.dart';
import '../../widgets/app_bar_widget.dart';
import 'certificate_details_screen.dart';

class CertificatesScreen extends StatelessWidget {
  const CertificatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CertificateModel> certificates = const [
      CertificateModel(
        certificateId: "SKL-CERT-8X4K92P7",
        courseName: "Flutter Development",
        studentName: "OMKI User",
        issueDate: "08 June 2026",
      ),
      CertificateModel(
        certificateId: "SKL-CERT-5M7T31QK",
        courseName: "AI & ChatGPT Masterclass",
        studentName: "OMKI User",
        issueDate: "10 June 2026",
      ),
      CertificateModel(
        certificateId: "SKL-CERT-9P2X74LM",
        courseName: "Digital Marketing Pro",
        studentName: "OMKI User",
        issueDate: "15 June 2026",
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Certificates",
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: certificates.length,
        itemBuilder: (context, index) {
          final certificate = certificates[index];

          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Icon(
                    Icons.workspace_premium,
                    color: Colors.amber,
                    size: 60,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    certificate.courseName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    certificate.certificateId,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.verified,
                        color: Colors.green,
                        size: 18,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Verified Certificate",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(
                        Icons.visibility,
                      ),
                      label: const Text(
                        "View Certificate",
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CertificateDetailsScreen(
                              certificate: certificate,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}