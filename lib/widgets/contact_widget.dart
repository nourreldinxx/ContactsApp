// utils/contact_widget.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/appColors.dart';
import '../widgets/buttons.dart';
import '../utils/contacts_provider.dart';
import '../utils/contacts_model.dart';

class ContactItem extends StatelessWidget {
  final Contact contact;

  const ContactItem({
    required this.contact,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
        decoration: BoxDecoration(
          color: AppColors.latte,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25)
                  ),
                  child: Image.file(
                      File(contact.image),
                      fit: BoxFit.cover,
                      width: 210,
                      height: 210
                  ),
                ),

                Positioned(
                  bottom: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.latte,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(contact.name, style: TextStyle(color: AppColors.navy, fontSize: 16)),
                  ),
                )
              ],
            ),
            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.mail, color: AppColors.navy),
                  const SizedBox(width: 8),
                  Expanded(
                      child: Text(
                          contact.email,
                          style: TextStyle(color: AppColors.navy, fontSize: 12))),

                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.phone_in_talk, color: AppColors.navy),
                  const SizedBox(width: 8),
                  Expanded(child: Text(contact.phone, style: TextStyle(color: AppColors.navy, fontSize: 12))),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Button(
                type: 'delete',
                text: 'Delete',
                onPressed: () {
                  final contactsProvider = Provider.of<ContactsProvider>(context, listen: false);
                  contactsProvider.deleteContact(contact);
                }
            )
          ],
        )
    );
  }
}