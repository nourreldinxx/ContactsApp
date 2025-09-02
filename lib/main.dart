import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_contacts/screens/bottom_sheet.dart';
import 'package:flutter_contacts/screens/home.dart';
import 'package:flutter_contacts/utils/contacts_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ContactsProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          Home.routeName: (context) => const Home(),
          BottomCard.routeName: (context) => const BottomCard(),
        },
        initialRoute: Home.routeName,
      ),
    );
  }
}