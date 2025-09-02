import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../utils/Fonts.dart';
import '../utils/appColors.dart';
import '../widgets/buttons.dart';
import '../utils/contacts_model.dart';
import '../utils/contacts_provider.dart';

class BottomCard extends StatefulWidget {
  const BottomCard({super.key});
  static const String routeName = '/bottom-sheet';

  @override
  State<BottomCard> createState() => _BottomCardState();
}

class _BottomCardState extends State<BottomCard> {
  String name = "User Name";
  String email = "example@email.com";
  String phone = "+200000000000";
  String image = ""; // Use empty string instead of null

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom*0.8,
        ),
        child: Container(
            height: MediaQuery.of(context).size.height * 0.6,
            decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25)
                )
            ),
            child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                      height: 4,
                      width: 150,
                      decoration: BoxDecoration(
                          color: AppColors.latte,
                          borderRadius: BorderRadius.circular(50)
                      )
                  ),
                  Row(
                      children: [
                        InkWell(
                            onTap: () async {
                              final newImage = await pickAnImage();
                              if (newImage != null) {
                                setState(() {
                                  image = newImage;
                                });
                              }
                            },
                            child: Container(
                                margin: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.latte, width: 2)
                                ),
                                child: _buildPhoto()
                            )
                        ),
                        Column(
                            children: [
                              Container(
                                  width: 250,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      border: Border(bottom: BorderSide(color: AppColors.latte, width: 2))
                                  ),
                                  child: Text(name, style: Fonts.mediumTitle)
                              ),
                              Container(
                                  width: 250,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      border: Border(bottom: BorderSide(color: AppColors.latte, width: 2))
                                  ),
                                  child: Text(email, style: Fonts.mediumTitle)
                              ),
                              Container(
                                  width: 250,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      border: Border(bottom: BorderSide(color: AppColors.latte, width: 2))
                                  ),
                                  child: Text(phone, style: Fonts.mediumTitle)
                              )
                            ]
                        )
                      ]
                  ),
                  _buildField("Enter User Name"),
                  _buildField("Enter User Email"),
                  _buildField("Enter User phone"),
                  const SizedBox(height: 16),
                  Button(
                      type: "Enter",
                      text: "Add Contact",
                      onPressed: () {
                        if (image.isEmpty) {
                          // Show error or use default image
                          return;
                        }

                        final contactsProvider = Provider.of<ContactsProvider>(context, listen: false);

                        contactsProvider.addContact(Contact(
                            name: name,
                            email: email,
                            image: image,
                            phone: phone
                        ));

                        // Reset form
                        name = "User Name";
                        email = "example@email.com";
                        phone = "+200000000000";
                        image = "";

                        Navigator.pop(context);
                      }
                  ),
                  const SizedBox(height: 16),
                ]
            )
        )
    );
  }

  Widget _buildPhoto() {
    if (image.isEmpty) {
      return Container(
          child: Lottie.asset(
              "assets/animations/image_picker.json",
              width: 120,
              height: 120
          )
      );
    } else {
      return Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
          child: Image.file(
              File(image),
              width: 120,
              height: 120,
              fit: BoxFit.cover
          )
      );
    }
  }

  Widget _buildField(String hintText) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: TextFormField(
            style: TextStyle(color: AppColors.icedWhite, fontSize: 16),
            cursorColor: AppColors.latte,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(16),
              fillColor: AppColors.navy,
              hintText: hintText,
              hintStyle: TextStyle(color: AppColors.icedWhite, fontSize: 16),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.latte, width: 2)
              ),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.latte, width: 2)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.latte, width: 2)
              ),
              filled: true,
            ),
            onChanged: (value) {
              if (hintText == "Enter User Name") {
                name = value;
                setState(() {});

              } else if (hintText == "Enter User Email") {
                email = value;
                setState(() {});

              } else if (hintText == "Enter User phone") {
                phone = value;
                setState(() {});


              }
            }
        )
    );
  }

  Future<String?> pickAnImage() async {
      final ImagePicker picker = ImagePicker();
      final XFile? imageFile = await picker.pickImage(source: ImageSource.gallery);
      return imageFile?.path;
  }
}