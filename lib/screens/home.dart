import 'package:flutter/material.dart';
import 'package:flutter_contacts/utils/appColors.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../utils/Fonts.dart';
import '../widgets/contact_widget.dart'; 
import '../utils/contacts_provider.dart';
import 'bottom_sheet.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  static const String routeName = '/home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  void _openBottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => const BottomCard(),
    );
  }
bool dummy = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<ContactsProvider>(
      builder: (context, contactsProvider, child) {
        final isEmpty = contactsProvider.contacts.isEmpty;

        return Scaffold(
            backgroundColor: AppColors.navy,
            appBar: AppBar(
                backgroundColor: AppColors.navy,
                title: Image.asset("assets/images/routeLogo.png")
            ),
            body: isEmpty
                ?Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  Lottie.asset("assets/animations/empty_list.json"),
                  Text("There is No Contacts Added Here", style: Fonts.largeTitle)

                ])

                : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: contactsProvider.contacts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.55,
              ),
              itemBuilder: (context, index) {
                return ContactItem(contact: contactsProvider.contacts[index]);
              },
            ),
         floatingActionButton: isEmpty
             ? FloatingActionButton(
             onPressed: _openBottomSheet,
             backgroundColor: AppColors.latte,
             child: Icon(Icons.add, color: AppColors.navy)
         )
             :
             Column(
               mainAxisAlignment: MainAxisAlignment.end,
               children: [
                 FloatingActionButton(
                     onPressed: (){
                       contactsProvider.removeLastContact();
                     },
                     backgroundColor: AppColors.red,
                     child: Icon(Icons.delete, color: AppColors.icedWhite),

                 ),
                 SizedBox(height: 16,),
                 FloatingActionButton(
                 onPressed: _openBottomSheet,
                 backgroundColor: AppColors.latte,
                 child: Icon(Icons.add, color: AppColors.navy),
                            ),
               ],
             ),

        );
      },
    );
  }
}