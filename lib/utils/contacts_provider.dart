import 'package:flutter/foundation.dart';
import 'contacts_model.dart';
  final List<Contact> _contacts = [];

class ContactsProvider with ChangeNotifier  {


  List<Contact> get contacts => _contacts;

  void addContact(Contact newContact) {
    _contacts.add(newContact);
    notifyListeners();
  }

  void deleteContact(Contact contact) {
    _contacts.remove(contact);
    notifyListeners();
  }

  void removeLastContact() {
    _contacts.removeLast();
    notifyListeners();
  }
}
