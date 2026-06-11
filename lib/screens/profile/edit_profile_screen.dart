import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../services/storage/local_storage_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  File? profileImage;

  final TextEditingController nameController =
      TextEditingController(
    text: "OMKI User",
  );

  final TextEditingController phoneController =
      TextEditingController(
    text: "9876543210",
  );

  final TextEditingController dobController =
      TextEditingController(
    text: "01/01/2000",
  );

  final TextEditingController cityController =
      TextEditingController(
    text: "Ghaziabad",
  );

  final TextEditingController stateController =
      TextEditingController(
    text: "Uttar Pradesh",
  );

  final TextEditingController countryController =
      TextEditingController(
    text: "India",
  );

  final TextEditingController emailController =
      TextEditingController(
    text: "user@OMKI.com",
  );

  final TextEditingController omkiIdController =
      TextEditingController(
    text: "SKLA7K9X2P8",
  );

  String selectedGender = "Male";

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final imagePath =
        await LocalStorageService.getString(
      "profile_image",
    );

    final savedName =
        await LocalStorageService.getString(
      "profile_name",
    );

    final savedPhone =
        await LocalStorageService.getString(
      "profile_phone",
    );

    if (!mounted) return;

    setState(() {
      if (imagePath != null &&
          File(imagePath).existsSync()) {
        profileImage = File(imagePath);
      }

      if (savedName != null) {
        nameController.text = savedName;
      }

      if (savedPhone != null) {
        phoneController.text = savedPhone;
      }
    });
  }

  Future<void> _saveProfile() async {
    await LocalStorageService.saveString(
      "profile_name",
      nameController.text,
    );

    await LocalStorageService.saveString(
      "profile_phone",
      phoneController.text,
    );

    if (profileImage != null) {
      await LocalStorageService.saveString(
        "profile_image",
        profileImage!.path,
      );
    }
  }

  Future<void> _pickImage(
    ImageSource source,
  ) async {
    final XFile? image =
        await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image == null) return;

    final file = File(image.path);

    setState(() {
      profileImage = file;
    });

    await LocalStorageService.saveString(
      "profile_image",
      file.path,
    );
  }

  Future<void> _choosePhoto() async {
    await showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                ),
                title: const Text(
                  "Choose from Gallery",
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _pickImage(
                    ImageSource.gallery,
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                ),
                title: const Text(
                  "Take Photo",
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _pickImage(
                    ImageSource.camera,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _selectDate() async {
    final pickedDate =
        await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate == null) return;

    setState(() {
      dobController.text =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    });
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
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
    nameController.dispose();
    phoneController.dispose();
    dobController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    emailController.dispose();
    omkiIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messenger =
        ScaffoldMessenger.of(context);

    return Scaffold(
      backgroundColor:
          const Color(0xffF8FAFC),
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            Stack(
              alignment:
                  Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor:
                      const Color(
                    0xffEEE8FF,
                  ),
                  backgroundImage:
                      profileImage != null
                          ? FileImage(
                              profileImage!,
                            )
                          : null,
                  child:
                      profileImage == null
                          ? const Icon(
                              Icons.person,
                              size: 65,
                              color: Colors
                                  .deepPurple,
                            )
                          : null,
                ),
                CircleAvatar(
                  backgroundColor:
                      Colors.deepPurple,
                  child: IconButton(
                    onPressed:
                        _choosePhoto,
                    icon: const Icon(
                      Icons.camera_alt,
                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 15,
            ),

            TextButton.icon(
              onPressed:
                  _choosePhoto,
              icon: const Icon(
                Icons.edit,
              ),
              label: const Text(
                "Change Profile Photo",
              ),
            ),

            const SizedBox(
              height: 25,
            ),

            buildField(
              controller:
                  omkiIdController,
              label: "OMKI ID",
              readOnly: true,
            ),

            buildField(
              controller:
                  emailController,
              label:
                  "Registered Email",
              readOnly: true,
            ),

            buildField(
              controller:
                  nameController,
              label: "Full Name",
            ),

            buildField(
              controller:
                  phoneController,
              label:
                  "Mobile Number",
            ),

            buildField(
              controller:
                  dobController,
              label:
                  "Date of Birth",
              readOnly: true,
              onTap: _selectDate,
            ),

            DropdownButtonFormField<
                String>(
              initialValue:
                  selectedGender,
              decoration:
                  const InputDecoration(
                labelText: "Gender",
                border:
                    OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Male",
                  child:
                      Text("Male"),
                ),
                DropdownMenuItem(
                  value: "Female",
                  child:
                      Text("Female"),
                ),
                DropdownMenuItem(
                  value: "Other",
                  child:
                      Text("Other"),
                ),
              ],
              onChanged: (value) {
                if (value == null) {
                  return;
                }

                setState(() {
                  selectedGender =
                      value;
                });
              },
            ),

            const SizedBox(
              height: 16,
            ),

            buildField(
              controller:
                  cityController,
              label: "City",
            ),

            buildField(
              controller:
                  stateController,
              label: "State",
            ),

            buildField(
              controller:
                  countryController,
              label: "Country",
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              width:
                  double.infinity,
              height: 55,
              child:
                  ElevatedButton.icon(
                icon: const Icon(
                  Icons.save,
                ),
                label: const Text(
                  "Save Changes",
                ),
                onPressed:
                    () async {
                  await _saveProfile();

                  if (!mounted) {
                    return;
                  }

                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Profile Updated Successfully",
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
  }
}