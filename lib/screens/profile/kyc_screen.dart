import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final ImagePicker picker = ImagePicker();

  final panController = TextEditingController();
  final aadhaarController = TextEditingController();
  final bankHolderController = TextEditingController();
  final bankNameController = TextEditingController();
  final accountController = TextEditingController();
  final ifscController = TextEditingController();

  File? panImage;
  File? aadhaarFrontImage;
  File? aadhaarBackImage;
  File? passbookImage;

  Future<void> pickImage(
    Function(File file) onSelected,
  ) async {
    final XFile? image =
        await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    setState(() {
      onSelected(File(image.path));
    });
  }

  Widget uploadCard({
    required String title,
    required File? file,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              const Color(0xffEEE8FF),
          child: Icon(
            file == null
                ? Icons.upload_file
                : Icons.check,
            color: Colors.deepPurple,
          ),
        ),
        title: Text(title),
        subtitle: Text(
          file == null
              ? "Upload Document"
              : "Document Selected",
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border:
              const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    panController.dispose();
    aadhaarController.dispose();
    bankHolderController.dispose();
    bankNameController.dispose();
    accountController.dispose();
    ifscController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF8FAFC),
      appBar: AppBar(
        title:
            const Text("KYC Verification"),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.verified_user,
                    color: Colors.orange,
                    size: 60,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "KYC Status : Pending",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Complete your KYC to unlock withdrawals and affiliate earnings.",
                    textAlign:
                        TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            buildField(
              controller: panController,
              label: "PAN Number",
            ),

            buildField(
              controller:
                  aadhaarController,
              label: "Aadhaar Number",
            ),

            buildField(
              controller:
                  bankHolderController,
              label:
                  "Bank Account Holder Name",
            ),

            buildField(
              controller:
                  bankNameController,
              label: "Bank Name",
            ),

            buildField(
              controller:
                  accountController,
              label: "Account Number",
            ),

            buildField(
              controller:
                  ifscController,
              label: "IFSC Code",
            ),

            const SizedBox(height: 10),

            uploadCard(
              title: "Upload PAN Card",
              file: panImage,
              onTap: () async {
                await pickImage(
                  (file) =>
                      panImage = file,
                );
              },
            ),

            uploadCard(
              title:
                  "Upload Aadhaar Front",
              file:
                  aadhaarFrontImage,
              onTap: () async {
                await pickImage(
                  (file) =>
                      aadhaarFrontImage =
                          file,
                );
              },
            ),

            uploadCard(
              title:
                  "Upload Aadhaar Back",
              file:
                  aadhaarBackImage,
              onTap: () async {
                await pickImage(
                  (file) =>
                      aadhaarBackImage =
                          file,
                );
              },
            ),

            uploadCard(
              title:
                  "Upload Bank Passbook",
              file: passbookImage,
              onTap: () async {
                await pickImage(
                  (file) =>
                      passbookImage =
                          file,
                );
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.verified,
                ),
                label: const Text(
                  "Submit KYC",
                ),
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "KYC Submitted Successfully",
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}